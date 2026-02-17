//
//  ChuckQuotesApp.swift
//  WordCute
//
//  Created by MAXIM GORNOSTAEV on 1/17/26.
//

import SwiftUI
import RealmSwift
import Security

@main
struct ChuckQuotesApp: SwiftUI.App {
    init() {
        RealmConfigurator.configureDefaultRealm()
    }

    var body: some Scene {
        WindowGroup {
            MainTabView()
                .environment(\.realmConfiguration, Realm.Configuration.defaultConfiguration)
        }
    }
}

private enum RealmConfigurator {
    private static let keychainAccount = "wordcute.realm.encryption.key"
    private static let keychainService = "com.wordcute.app"

    static func configureDefaultRealm() {
        guard let encryptionKey = loadOrCreateEncryptionKey() else {
            assertionFailure("Unable to load Realm encryption key from Keychain.")
            return
        }

        var configuration = Realm.Configuration.defaultConfiguration
        configuration.encryptionKey = encryptionKey

        if let fileURL = configuration.fileURL, FileManager.default.fileExists(atPath: fileURL.path) {
            migrateUnencryptedRealmIfNeeded(at: fileURL, encryptionKey: encryptionKey)
        }

        Realm.Configuration.defaultConfiguration = configuration
    }

    private static func migrateUnencryptedRealmIfNeeded(at fileURL: URL, encryptionKey: Data) {
        var encryptedConfig = Realm.Configuration.defaultConfiguration
        encryptedConfig.fileURL = fileURL
        encryptedConfig.encryptionKey = encryptionKey

        if (try? Realm(configuration: encryptedConfig)) != nil {
            return
        }

        let unencryptedConfig = Realm.Configuration(fileURL: fileURL)
        guard let unencryptedRealm = try? Realm(configuration: unencryptedConfig) else {
            return
        }

        let encryptedURL = fileURL.deletingLastPathComponent().appendingPathComponent("\(fileURL.lastPathComponent).encrypted")
        try? FileManager.default.removeItem(at: encryptedURL)

        do {
            try unencryptedRealm.writeCopy(toFile: encryptedURL, encryptionKey: encryptionKey)
            try FileManager.default.removeItem(at: fileURL)
            try FileManager.default.moveItem(at: encryptedURL, to: fileURL)
        } catch {
            assertionFailure("Failed to migrate Realm to encrypted file: \(error)")
        }
    }

    private static func loadOrCreateEncryptionKey() -> Data? {
        if let existingKey = loadKeyFromKeychain() {
            return existingKey
        }

        var keyData = Data(count: 64)
        let status = keyData.withUnsafeMutableBytes { bytes in
            SecRandomCopyBytes(kSecRandomDefault, 64, bytes.baseAddress!)
        }

        guard status == errSecSuccess else {
            return nil
        }

        return saveKeyToKeychain(keyData) ? keyData : nil
    }

    private static func loadKeyFromKeychain() -> Data? {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: keychainService,
            kSecAttrAccount as String: keychainAccount,
            kSecReturnData as String: true,
            kSecMatchLimit as String: kSecMatchLimitOne
        ]

        var item: AnyObject?
        let status = SecItemCopyMatching(query as CFDictionary, &item)

        guard status == errSecSuccess else {
            return nil
        }

        return item as? Data
    }

    private static func saveKeyToKeychain(_ key: Data) -> Bool {
        let attributes: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: keychainService,
            kSecAttrAccount as String: keychainAccount,
            kSecValueData as String: key
        ]

        let status = SecItemAdd(attributes as CFDictionary, nil)
        return status == errSecSuccess
    }
}

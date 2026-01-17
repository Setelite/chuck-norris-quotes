//
//  QuoteObject.swift
//  WordCute
//
//  Created by MAXIM GORNOSTAEV on 1/17/26.
//

import RealmSwift
import Foundation

final class QuoteObject: Object, ObjectKeyIdentifiable {
    @Persisted(primaryKey: true) var id: String
    @Persisted var text: String
    @Persisted var createdAt: Date
    @Persisted var category: CategoryObject?
}

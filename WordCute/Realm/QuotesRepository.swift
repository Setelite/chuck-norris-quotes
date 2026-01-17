//
//  QuotesRepository.swift
//  WordCute
//
//  Created by MAXIM GORNOSTAEV on 1/17/26.
//

import RealmSwift
import Foundation

final class QuotesRepository {

    private let realm = try! Realm()

    func save(dto: ChuckQuoteDTO) {
        try? realm.write {

            // защита от дублей цитат
            if realm.object(ofType: QuoteObject.self, forPrimaryKey: dto.id) != nil {
                return
            }

            let quote = QuoteObject()
            quote.id = dto.id
            quote.text = dto.value
            quote.createdAt = Date()

            if let categoryName = dto.categories.first {
                let category = realm.object(
                    ofType: CategoryObject.self,
                    forPrimaryKey: categoryName
                ) ?? CategoryObject(value: ["name": categoryName])

                category.quotes.append(quote)
                quote.category = category

                realm.add(category, update: .modified)
            }

            realm.add(quote)
        }
    }
}

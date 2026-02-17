//
//  CategoryObject.swift
//  WordCute
//
//  Created by MAXIM GORNOSTAEV on 1/17/26.
//

import RealmSwift

final class CategoryObject: Object, ObjectKeyIdentifiable {
    @Persisted(primaryKey: true) var name: String
    @Persisted var quotes = List<QuoteObject>()
}



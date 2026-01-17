//
//  CategoriesView.swift
//  WordCute
//
//  Created by MAXIM GORNOSTAEV on 1/17/26.
//

import SwiftUI
import RealmSwift

struct CategoriesView: View {

    @ObservedResults(CategoryObject.self) var categories

    var body: some View {
        List(categories) { category in
            NavigationLink(category.name) {
                CategoryQuotesView(category: category)
            }
        }
        .navigationTitle("Категории")
    }
}

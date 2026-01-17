//
//  QuotesListView.swift
//  WordCute
//
//  Created by MAXIM GORNOSTAEV on 1/17/26.
//

import SwiftUI
import RealmSwift

struct QuotesListView: View {

    @ObservedResults(
        QuoteObject.self,
        sortDescriptor: SortDescriptor(keyPath: "createdAt", ascending: false)
    ) var quotes

    var body: some View {
        List(quotes) { quote in
            VStack(alignment: .leading, spacing: 6) {
                Text(quote.text)
                if let category = quote.category {
                    Text(category.name)
                        .font(.caption)
                        .foregroundColor(.gray)
                }
            }
        }
        .navigationTitle("Все цитаты")
    }
}

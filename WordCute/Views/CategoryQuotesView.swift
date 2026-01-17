//
//  CategoryQuotesView.swift
//  WordCute
//
//  Created by MAXIM GORNOSTAEV on 1/17/26.
//

import SwiftUI

struct CategoryQuotesView: View {

    let category: CategoryObject

    var body: some View {
        List(category.quotes) { quote in
            Text(quote.text)
        }
        .navigationTitle(category.name)
    }
}

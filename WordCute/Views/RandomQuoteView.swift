//
//  RandomQuoteView.swift
//  WordCute
//
//  Created by MAXIM GORNOSTAEV on 1/17/26.
//

import SwiftUI

struct RandomQuoteView: View {

    @StateObject private var vm = RandomQuoteViewModel()

    var body: some View {
        VStack(spacing: 24) {
            Text(vm.quoteText)
                .multilineTextAlignment(.center)
                .padding()

            Button("Загрузить") {
                Task {
                    await vm.loadQuote()
                }
            }
        }
        .navigationTitle("Случайная цитата")
    }
}

//
//  RandomQuoteViewModel.swift
//  WordCute
//
//  Created by MAXIM GORNOSTAEV on 1/17/26.
//

import Foundation
internal import Combine

@MainActor
final class RandomQuoteViewModel: ObservableObject {

    @Published var quoteText: String = "Нажмите кнопку для загрузки"

    private let api = ChuckNorrisAPI()
    private let repository = QuotesRepository()

    func loadQuote() async {
        do {
            let dto = try await api.fetchRandomQuote()
            repository.save(dto: dto)
            quoteText = dto.value
        } catch {
            quoteText = "Ошибка загрузки"
        }
    }
}

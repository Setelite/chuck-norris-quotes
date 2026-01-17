//
//  ChuckNorrisAPI.swift
//  WordCute
//
//  Created by MAXIM GORNOSTAEV on 1/17/26.
//

import Foundation

struct ChuckQuoteDTO: Decodable {
    let id: String
    let value: String
    let categories: [String]
}

final class ChuckNorrisAPI {

    func fetchRandomQuote() async throws -> ChuckQuoteDTO {
        let url = URL(string: "https://api.chucknorris.io/jokes/random")!
        let (data, _) = try await URLSession.shared.data(from: url)
        return try JSONDecoder().decode(ChuckQuoteDTO.self, from: data)
    }
}

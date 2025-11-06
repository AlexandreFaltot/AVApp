//
//  Movie.swift
//  AVApp
//
//  Created by Alexandre Faltot on 09/10/2025.
//

import Foundation
import AVMacros

@SnakeCaseDecodable(dateFormatter: .movieApiFormatter())
struct MDBMovie {
    let adult: Bool
    let backdropPath: String?
    let genreIds: [Int]
    let id: Int
    let originalLanguage: String
    let originalTitle: String
    let overview: String
    let popularity: Double
    let posterPath: String?
    let releaseDate: Date?
    let title: String
    let video: Bool
    let voteAverage: Double
    let voteCount: Int
}

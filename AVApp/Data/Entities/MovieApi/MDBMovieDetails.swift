//
//  MDBMovieDetails.swift
//  AVApp
//
//  Created by Alexandre Faltot on 13/10/2025.
//

import Foundation
import AVMacros

@Clonable
@MemberwiseInit
@SnakeCaseDecodable(dateFormatter: .movieApiFormatter())
struct MDBMovieDetails {
    let adult: Bool
    let backdropPath: String?
    let belongsToCollection: MDBCollection?
    let budget: Int
    let genres: [MDBGenre]
    let homepage: String?
    let id: Int
    let imdbId: String?
    let originalLanguage: String
    let originalTitle: String
    let overview: String
    let popularity: Double
    let posterPath: String?
    let productionCompanies: [MDBProductionCompany]
    let productionCountries: [MDBProductionCountry]
    let releaseDate: Date?
    let revenue: Int
    let runtime: Int
    let spokenLanguages: [MDBSpokenLanguage]
    let status: String
    let tagline: String?
    let title: String
    let video: Bool
    let voteAverage: Double
    let voteCount: Int
}

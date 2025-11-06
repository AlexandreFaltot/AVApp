//
//  MovieResponse.swift
//  AVApp
//
//  Created by Alexandre Faltot on 09/10/2025.
//

import Foundation
import AVMacros

@SnakeCaseDecodable
struct MDBMoviesResponse {
    let page: Int
    let results: [MDBMovie]
    let totalPages: Int
    let totalResults: Int
}

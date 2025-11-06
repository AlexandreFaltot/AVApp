//
//  GenreResponse.swift
//  AVApp
//
//  Created by Alexandre Faltot on 09/10/2025.
//

import AVMacros

@Clonable
@MemberwiseInit
@SnakeCaseDecodable
struct MDBGenreResponse {
    var genres: [MDBGenre]
}

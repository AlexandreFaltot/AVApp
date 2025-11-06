//
//  MDBCollection.swift
//  AVApp
//
//  Created by Alexandre Faltot on 13/10/2025.
//

import AVMacros
import Foundation

@SnakeCaseDecodable
struct MDBCollection {
    let id: Int
    let name: String
    let posterPath: String?
    let backdropPath: String?
}

//
//  MDBProductionCountry.swift
//  AVApp
//
//  Created by Alexandre Faltot on 13/10/2025.
//

import Foundation
import AVMacros

@SnakeCaseDecodable
struct MDBProductionCountry {
    let iso3166_1: String
    let name: String
}

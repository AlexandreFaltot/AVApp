//
//  MDBProductionCompany.swift
//  AVApp
//
//  Created by Alexandre Faltot on 13/10/2025.
//

import Foundation
import AVMacros

@SnakeCaseDecodable
struct MDBProductionCompany {
    let id: Int
    let logoPath: String?
    let name: String
    let originCountry: String
}

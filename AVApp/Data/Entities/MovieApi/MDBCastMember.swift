//
//  MDBCastMember.swift
//  AVApp
//
//  Created by Alexandre Faltot on 13/10/2025.
//

import AVMacros
import Foundation

@Clonable
@MemberwiseInit
@SnakeCaseDecodable
struct MDBCastMember {
    let adult: Bool
    let gender: Int
    let id: Int
    let knownForDepartment: String
    let name: String
    let originalName: String
    let popularity: Double
    let profilePath: String?
    let castId: Int
    let character: String
    let creditId: String
    let order: Int
}

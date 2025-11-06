//
//  MDBCrewMember.swift
//  AVApp
//
//  Created by Alexandre Faltot on 13/10/2025.
//

import Foundation
import AVMacros

@Clonable
@MemberwiseInit
@SnakeCaseDecodable
struct MDBCrewMember {
    let adult: Bool
    let gender: Int
    let id: Int
    let knownForDepartment: String
    let name: String
    let originalName: String
    let popularity: Double
    let profilePath: String?
    let creditId: String
    let department: String
    let job: String
}

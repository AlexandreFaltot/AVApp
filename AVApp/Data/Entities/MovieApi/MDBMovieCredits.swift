//
//  MDBMovieCredits.swift
//  AVApp
//
//  Created by Alexandre Faltot on 13/10/2025.
//

import Foundation
import AVMacros

@SnakeCaseDecodable
struct MDBMovieCredits {
    let id: Int
    let cast: [MDBCastMember]
    let crew: [MDBCrewMember]
}

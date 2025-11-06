//
//  Genre.swift
//  AVApp
//
//  Created by Alexandre Faltot on 09/10/2025.
//

import AVMacros

@Clonable
@MemberwiseInit
@SnakeCaseDecodable
struct MDBGenre {
    var id: Int
    var name: String
}

#if DEBUG
extension MDBGenre {
    static var mock: MDBGenre { MDBGenre(id: 0, name: "name") }
}
#endif

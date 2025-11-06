//
//  MacroError.swift
//  
//
//  Created by Alexandre Faltot on 06/11/2025.
//


enum MacroError: Error, CustomStringConvertible {
    case notAStruct
    case provideDateFormatter

    var description: String {
        switch self {
        case .notAStruct:
            return "@SnakeCaseDecodable can only be applied to structs"
        case .provideDateFormatter:
            return "@SnakeCaseDecodable should have a DateFormatter provided when dealing with dates"
        }
    }
}

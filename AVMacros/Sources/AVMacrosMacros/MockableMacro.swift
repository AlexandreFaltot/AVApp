//
//  MockableMacro.swift
//  AVMacros
//
//  Created by Alexandre Faltot on 06/11/2025.
//

import SwiftCompilerPlugin
import SwiftSyntax
import SwiftSyntaxBuilder
import SwiftSyntaxMacros

public struct MockableMacro: MemberMacro {
    public static func expansion(
        of node: AttributeSyntax,
        providingMembersOf declaration: some DeclGroupSyntax,
        conformingTo protocols: [TypeSyntax],
        in context: some MacroExpansionContext
    ) throws -> [DeclSyntax] {
        guard let structDecl = declaration.as(StructDeclSyntax.self) else {
            throw MacroError.notAStruct
        }

        let properties = extractProperties(from: structDecl)

        return [DeclSyntax("static var mock: \(structDecl.name.trimmed) { \(structDecl.name)(\(raw: properties.map { "\($0.name): \(mockValue(for: $0))" }.joined(separator: ", "))) }")]
    }

    static func mockValue(for property: Property) -> String {
        var typeDesc = property.type.description
        if typeDesc.last == "?" {
            typeDesc.removeLast()
        }

        return switch typeDesc {
        case "Int", "Int8", "Int16", "Int32", "Int64",
             "UInt8", "UInt16", "UInt32", "UInt64": "0"
        case "Double", "Float": "0.0"
        case "String": "\"\(property.name)\""
        case "Bool": "true"
        default: ".mock"
        }
    }
}

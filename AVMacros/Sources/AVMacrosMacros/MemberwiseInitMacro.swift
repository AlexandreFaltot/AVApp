//
//  MemberwiseInitMacro.swift
//  AVMacros
//
//  Created by Alexandre Faltot on 06/11/2025.
//

import SwiftCompilerPlugin
import SwiftSyntax
import SwiftSyntaxBuilder
import SwiftSyntaxMacros

public struct MemberwiseInitMacro: MemberMacro {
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

        let initDecl = try InitializerDeclSyntax("init(\(raw: properties.map { "\($0.name): \($0.type)" }.joined(separator: ", ")))") {
            for p in properties {
                CodeBlockItemSyntax("self.\(raw: p.name) = \(raw: p.name)")
            }
        }

        return [DeclSyntax(initDecl)]
    }
}

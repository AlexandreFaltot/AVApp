//
//  CopyableMacro.swift
//  AVMacros
//
//  Created by Alexandre Faltot on 06/11/2025.
//


import SwiftCompilerPlugin
import SwiftSyntax
import SwiftSyntaxBuilder
import SwiftSyntaxMacros
import Foundation

public struct ClonableMacro: MemberMacro, ExtensionMacro {
    public static func expansion(of node: SwiftSyntax.AttributeSyntax, attachedTo declaration: some SwiftSyntax.DeclGroupSyntax, providingExtensionsOf type: some SwiftSyntax.TypeSyntaxProtocol, conformingTo protocols: [SwiftSyntax.TypeSyntax], in context: some SwiftSyntaxMacros.MacroExpansionContext) throws -> [SwiftSyntax.ExtensionDeclSyntax] {
        let codableExtension = try ExtensionDeclSyntax("extension \(type): Clonable") {}

        return [codableExtension]
    }

    public static func expansion(
        of node: AttributeSyntax,
        providingMembersOf declaration: some DeclGroupSyntax,
        conformingTo protocols: [TypeSyntax],
        in context: some MacroExpansionContext
    ) throws -> [DeclSyntax] {
        guard let structDecl = declaration.as(StructDeclSyntax.self) else {
            throw MacroError.notAStruct
        }

        // Extract properties from the struct
        let properties = extractProperties(from: structDecl)

        // Build the copy function using SwiftSyntax builders
        let copyFunction = try FunctionDeclSyntax("func copy(\(raw: properties.map { "\($0.name): \($0.type)? = nil" }.joined(separator: ", "))) -> \(raw: structDecl.name)") {
            CodeBlockItemSyntax("\(structDecl.name.trimmed)(\(raw: properties.map { "\($0.name): \($0.name) ?? self.\($0.name)" }.joined(separator: ", ")))")
        }

        return [DeclSyntax(copyFunction)]
    }
}

//
//  SnakeCaseDecodableMacro.swift
//  AVMacros
//
//  Created by Alexandre Faltot on 06/11/2025.
//


import SwiftCompilerPlugin
import SwiftSyntax
import SwiftSyntaxBuilder
import SwiftSyntaxMacros
import Foundation

public struct SnakeCaseDecodableMacro: MemberMacro, ExtensionMacro {
    public static func expansion(of node: SwiftSyntax.AttributeSyntax, attachedTo declaration: some SwiftSyntax.DeclGroupSyntax, providingExtensionsOf type: some SwiftSyntax.TypeSyntaxProtocol, conformingTo protocols: [SwiftSyntax.TypeSyntax], in context: some SwiftSyntaxMacros.MacroExpansionContext) throws -> [SwiftSyntax.ExtensionDeclSyntax] {
        let codableExtension = try ExtensionDeclSyntax("extension \(type): Decodable") {}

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

        let members = structDecl.memberBlock.members
        let variableDecls = members.compactMap { $0.decl.as(VariableDeclSyntax.self) }
        let arguments = node.arguments?.as(LabeledExprListSyntax.self) ?? []

        let properties = variableDecls.flatMap { varDecl -> [(identifier: String, typeSyntax: TypeSyntax, snakeCaseName: String)] in
            varDecl.bindings.compactMap { binding in
                guard let identifier = binding.pattern.as(IdentifierPatternSyntax.self)?.identifier.text,
                      let typeSyntax = binding.typeAnnotation?.type else {
                    return nil
                }
                let snakeCaseName = identifier.camelToSnakeCase()
                return (identifier, typeSyntax, snakeCaseName)
            }
        }

        guard !properties.isEmpty else {
            return []
        }

        if properties.contains(where: { $0.typeSyntax.description == "Date" || $0.typeSyntax.description == "Date?" }) && arguments.first == nil {
            throw MacroError.provideDateFormatter
        }

        let codingKeysEnum = try EnumDeclSyntax("enum CodingKeys: String, CodingKey") {
            for property in properties {
                DeclSyntax("case \(raw: property.identifier) = \"\(raw: property.snakeCaseName)\"")
            }
        }

        let decodeFunc = try InitializerDeclSyntax("init(from decoder: any Decoder) throws") {
            CodeBlockItemSyntax("let container = try decoder.container(keyedBy: CodingKeys.self)")
            for property in properties {
                let optionalChar = property.typeSyntax.is(OptionalTypeSyntax.self) ? "?" : ""
                if property.typeSyntax.description == "Date" || property.typeSyntax.description == "Date?" {
                    CodeBlockItemSyntax("self.\(raw: property.identifier) = try\(raw: optionalChar) container.decode(.\(raw: property.identifier), using: \(raw: arguments.first?.expression.description ?? "nil"))")
                } else {
                    CodeBlockItemSyntax("self.\(raw: property.identifier) = try\(raw: optionalChar) container.decode(.\(raw: property.identifier))")
                }
            }
        }
        return [DeclSyntax(codingKeysEnum),
                DeclSyntax(decodeFunc)]
    }
}


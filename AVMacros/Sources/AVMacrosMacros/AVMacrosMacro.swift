import SwiftCompilerPlugin
import SwiftSyntax
import SwiftSyntaxBuilder
import SwiftSyntaxMacros
import Foundation

@main
struct AVMacrosPlugin: CompilerPlugin {
    let providingMacros: [Macro.Type] = [
        ClonableMacro.self,
        MockableMacro.self,
        MemberwiseInitMacro.self,
        SnakeCaseDecodableMacro.self
    ]
}

func extractProperties(from structDecl: StructDeclSyntax) -> [Property] {
    let members = structDecl.memberBlock.members
    let variableDecls = members.compactMap { $0.decl.as(VariableDeclSyntax.self) }

    return variableDecls.flatMap { varDecl -> [Property] in
        varDecl.bindings.compactMap { binding in
            guard let identifier = binding.pattern.as(IdentifierPatternSyntax.self)?.identifier.text,
                  let type = binding.typeAnnotation?.type else {
                return nil
            }
            return Property(name: identifier, type: type)
        }
    }
}

//
//  File.swift
//  AVMacros
//
//  Created by Alexandre Faltot on 06/11/2025.
//


import SwiftCompilerPlugin
import SwiftSyntax
import SwiftSyntaxBuilder
import SwiftSyntaxMacros
import Foundation

extension String {
    func camelToSnakeCase() -> String {
        var result = ""
        for index in self.indices {
            let character = self[index]
            let needsBreak = (character.isUppercase || character.isNumber && !(self[self.index(before: index)].isNumber || self[self.index(before: index)] == "_"))
            if needsBreak {
                if index != self.startIndex {
                    result += "_"
                }
                result += character.lowercased()
            } else {
                result += String(character)
            }
        }
        return result
    }
}

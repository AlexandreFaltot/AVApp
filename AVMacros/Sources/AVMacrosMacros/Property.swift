//
//  Property.swift
//  AVMacros
//
//  Created by Alexandre Faltot on 06/11/2025.
//


import SwiftCompilerPlugin
import SwiftSyntax
import SwiftSyntaxBuilder
import SwiftSyntaxMacros
import Foundation

struct Property {
    let name: String
    let type: TypeSyntax
}

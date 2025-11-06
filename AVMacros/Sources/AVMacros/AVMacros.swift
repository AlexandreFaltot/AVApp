// The Swift Programming Language
// https://docs.swift.org/swift-book

import Foundation

@attached(member, names: named(init))
public macro MemberwiseInit() = #externalMacro(module: "AVMacrosMacros", type: "MemberwiseInitMacro")

@attached(member, names: named(mock))
public macro Mockable() = #externalMacro(module: "AVMacrosMacros", type: "MockableMacro")

/// Macro that adds Codable conformance with snake_case CodingKeys
@attached(member, names: named(CodingKeys), named(init(from:)))
@attached(extension, conformances: Decodable)
public macro SnakeCaseDecodable(dateFormatter: DateFormatter? = nil) = #externalMacro(module: "AVMacrosMacros", type: "SnakeCaseDecodableMacro")


/// Macro that adds Codable conformance with snake_case CodingKeys
@attached(member, names: named(copy))
@attached(extension, conformances: Clonable)
public macro Clonable() = #externalMacro(module: "AVMacrosMacros", type: "ClonableMacro")


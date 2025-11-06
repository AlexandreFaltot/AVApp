import AVMacros
import Foundation
import Observation

let myDateFormatter = DateFormatter()
myDateFormatter.dateFormat = "dd-MM-yyyy"

@Clonable
@MemberwiseInit
@SnakeCaseDecodable(dateFormatter: myDateFormatter)
struct MyStruct {
    let myValue: String
    let otherValue: Date
    let yetAnotherValue: String?
    let myVal: URL
    let iso2130_12_231: Int?
}

@Clonable
@Mockable
struct MyCopyableStruct {
    let name: String
    let age: Int
    let attribute: String?
}

struct MyDecodable: Decodable, Copyable {
    let name: String
    let age: Int
    let attribute: String?

    enum CodingKeys: CodingKey {
        case name
        case age
        case attribute
    }

    init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.name = try container.decode(.name)
        self.age = try container.decode(.age)
        self.attribute = try? container.decode(.attribute)
    }
}


// Usage:
let json = """
{
    "my_value": "John",
    "other_value": "12-05-2023",
    "yet_another_value": "john@example.com",
    "iso_2130_12_231": 123,
    "my_val": "https://www.example.com"
}
""".data(using: .utf8)!

let decoder = JSONDecoder()
let user = try decoder.decode(MyStruct.self, from: json)
let copyable = MyCopyableStruct(name: "Name", age: 45, attribute: nil)
let mock = MyCopyableStruct.mock

print(mock.copy(age: 12))
print(copyable)
print(copyable.copy(name: "Roger"))
print(user)
print(user.copy(myValue: "New value", otherValue: Date(), myVal: nil))

let copies: [any Copyable] = [user, copyable]
print(copies)

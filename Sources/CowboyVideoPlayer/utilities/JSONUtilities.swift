import Foundation

func save<T: Codable>(_ object: T, to fileURL: URL) throws {
    let encoder: JSONEncoder = JSONEncoder()
    encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
    let data: Data = try encoder.encode(object)
    try data.write(to: fileURL, options: .atomic)
}

func load<T: Codable>(from fileURL: URL, as type: T.Type) throws -> T {
    let data: Data = try Data(contentsOf: fileURL)
    let decoder: JSONDecoder = JSONDecoder()
    return try decoder.decode(T.self, from: data)
}

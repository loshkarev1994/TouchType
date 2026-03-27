import Foundation

struct Lesson: Identifiable, Codable, Hashable {
    static func == (lhs: Lesson, rhs: Lesson) -> Bool {
        lhs.id == rhs.id
    }

    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
    let id: UUID
    let title: String
    let description: String
    let keys: [Character]
    let exercises: [String]

    init(id: UUID = UUID(), title: String, description: String, keys: [Character], exercises: [String]) {
        self.id = id
        self.title = title
        self.description = description
        self.keys = keys
        self.exercises = exercises
    }

    // Custom Codable for Character array
    enum CodingKeys: String, CodingKey {
        case id, title, description, keys, exercises
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        id = try container.decode(UUID.self, forKey: .id)
        title = try container.decode(String.self, forKey: .title)
        description = try container.decode(String.self, forKey: .description)
        let keysString = try container.decode(String.self, forKey: .keys)
        keys = Array(keysString)
        exercises = try container.decode([String].self, forKey: .exercises)
    }

    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(id, forKey: .id)
        try container.encode(title, forKey: .title)
        try container.encode(description, forKey: .description)
        try container.encode(String(keys), forKey: .keys)
        try container.encode(exercises, forKey: .exercises)
    }
}

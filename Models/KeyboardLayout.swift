import SwiftUI

enum Finger: String, CaseIterable {
    case leftPinky
    case leftRing
    case leftMiddle
    case leftIndex
    case rightIndex
    case rightMiddle
    case rightRing
    case rightPinky
    case thumb

    var color: Color {
        switch self {
        case .leftPinky, .rightPinky: return .pink
        case .leftRing, .rightRing: return .orange
        case .leftMiddle, .rightMiddle: return .green
        case .leftIndex, .rightIndex: return .blue
        case .thumb: return .purple
        }
    }

    var name: String {
        switch self {
        case .leftPinky: return "Left Pinky"
        case .leftRing: return "Left Ring"
        case .leftMiddle: return "Left Middle"
        case .leftIndex: return "Left Index"
        case .rightIndex: return "Right Index"
        case .rightMiddle: return "Right Middle"
        case .rightRing: return "Right Ring"
        case .rightPinky: return "Right Pinky"
        case .thumb: return "Thumb"
        }
    }
}

enum KeyRow: Int, CaseIterable {
    case number = 0
    case top = 1
    case home = 2
    case bottom = 3
    case modifiers = 4
    case space = 5
}

enum KeyType {
    case character
    case modifier
    case special
    case space
}

struct KeyInfo: Identifiable {
    let id = UUID()
    let char: Character
    let shiftChar: Character?
    let label: String
    let finger: Finger
    let row: KeyRow
    let isHomeKey: Bool
    let keyType: KeyType
    let widthMultiplier: CGFloat

    init(
        char: Character,
        shiftChar: Character? = nil,
        label: String? = nil,
        finger: Finger,
        row: KeyRow,
        isHomeKey: Bool = false,
        keyType: KeyType = .character,
        widthMultiplier: CGFloat = 1.0
    ) {
        self.char = char
        self.shiftChar = shiftChar
        self.label = label ?? String(char)
        self.finger = finger
        self.row = row
        self.isHomeKey = isHomeKey
        self.keyType = keyType
        self.widthMultiplier = widthMultiplier
    }
}

struct KeyboardLayout {
    // Full Apple Magic Keyboard layout
    static let appleKeyboard: [[KeyInfo]] = [
        // Number row: ` 1 2 3 4 5 6 7 8 9 0 - = (Delete)
        [
            KeyInfo(char: "`", shiftChar: "~", finger: .leftPinky, row: .number),
            KeyInfo(char: "1", shiftChar: "!", finger: .leftPinky, row: .number),
            KeyInfo(char: "2", shiftChar: "@", finger: .leftRing, row: .number),
            KeyInfo(char: "3", shiftChar: "#", finger: .leftMiddle, row: .number),
            KeyInfo(char: "4", shiftChar: "$", finger: .leftIndex, row: .number),
            KeyInfo(char: "5", shiftChar: "%", finger: .leftIndex, row: .number),
            KeyInfo(char: "6", shiftChar: "^", finger: .rightIndex, row: .number),
            KeyInfo(char: "7", shiftChar: "&", finger: .rightIndex, row: .number),
            KeyInfo(char: "8", shiftChar: "*", finger: .rightMiddle, row: .number),
            KeyInfo(char: "9", shiftChar: "(", finger: .rightRing, row: .number),
            KeyInfo(char: "0", shiftChar: ")", finger: .rightPinky, row: .number),
            KeyInfo(char: "-", shiftChar: "_", finger: .rightPinky, row: .number),
            KeyInfo(char: "=", shiftChar: "+", finger: .rightPinky, row: .number),
        ],
        // Top row: Q W E R T Y U I O P [ ] \
        [
            KeyInfo(char: "Q", finger: .leftPinky, row: .top),
            KeyInfo(char: "W", finger: .leftRing, row: .top),
            KeyInfo(char: "E", finger: .leftMiddle, row: .top),
            KeyInfo(char: "R", finger: .leftIndex, row: .top),
            KeyInfo(char: "T", finger: .leftIndex, row: .top),
            KeyInfo(char: "Y", finger: .rightIndex, row: .top),
            KeyInfo(char: "U", finger: .rightIndex, row: .top),
            KeyInfo(char: "I", finger: .rightMiddle, row: .top),
            KeyInfo(char: "O", finger: .rightRing, row: .top),
            KeyInfo(char: "P", finger: .rightPinky, row: .top),
            KeyInfo(char: "[", shiftChar: "{", finger: .rightPinky, row: .top),
            KeyInfo(char: "]", shiftChar: "}", finger: .rightPinky, row: .top),
            KeyInfo(char: "\\", shiftChar: "|", finger: .rightPinky, row: .top),
        ],
        // Home row: A S D F G H J K L ; ' (Return)
        [
            KeyInfo(char: "A", finger: .leftPinky, row: .home, isHomeKey: true),
            KeyInfo(char: "S", finger: .leftRing, row: .home, isHomeKey: true),
            KeyInfo(char: "D", finger: .leftMiddle, row: .home, isHomeKey: true),
            KeyInfo(char: "F", finger: .leftIndex, row: .home, isHomeKey: true),
            KeyInfo(char: "G", finger: .leftIndex, row: .home),
            KeyInfo(char: "H", finger: .rightIndex, row: .home),
            KeyInfo(char: "J", finger: .rightIndex, row: .home, isHomeKey: true),
            KeyInfo(char: "K", finger: .rightMiddle, row: .home, isHomeKey: true),
            KeyInfo(char: "L", finger: .rightRing, row: .home, isHomeKey: true),
            KeyInfo(char: ";", shiftChar: ":", finger: .rightPinky, row: .home, isHomeKey: true),
            KeyInfo(char: "'", shiftChar: "\"", finger: .rightPinky, row: .home),
        ],
        // Bottom row: Z X C V B N M , . /
        [
            KeyInfo(char: "Z", finger: .leftPinky, row: .bottom),
            KeyInfo(char: "X", finger: .leftRing, row: .bottom),
            KeyInfo(char: "C", finger: .leftMiddle, row: .bottom),
            KeyInfo(char: "V", finger: .leftIndex, row: .bottom),
            KeyInfo(char: "B", finger: .leftIndex, row: .bottom),
            KeyInfo(char: "N", finger: .rightIndex, row: .bottom),
            KeyInfo(char: "M", finger: .rightIndex, row: .bottom),
            KeyInfo(char: ",", shiftChar: "<", finger: .rightMiddle, row: .bottom),
            KeyInfo(char: ".", shiftChar: ">", finger: .rightRing, row: .bottom),
            KeyInfo(char: "/", shiftChar: "?", finger: .rightPinky, row: .bottom),
        ],
        // Space row
        [
            KeyInfo(char: " ", label: "Space", finger: .thumb, row: .space, keyType: .space),
        ]
    ]

    // Modifier keys for Apple keyboard
    static let modifierKeys: [KeyInfo] = [
        KeyInfo(char: "\t", label: "Tab", finger: .leftPinky, row: .modifiers, keyType: .modifier, widthMultiplier: 1.5),
        KeyInfo(char: "\u{21EA}", label: "Caps", finger: .leftPinky, row: .modifiers, keyType: .modifier, widthMultiplier: 1.75),
        KeyInfo(char: "\u{21E7}", label: "Shift", finger: .leftPinky, row: .modifiers, keyType: .modifier, widthMultiplier: 2.25),
        KeyInfo(char: "\u{2318}", label: "Cmd", finger: .thumb, row: .modifiers, keyType: .modifier, widthMultiplier: 1.25),
        KeyInfo(char: "\u{2325}", label: "Option", finger: .thumb, row: .modifiers, keyType: .modifier, widthMultiplier: 1.25),
        KeyInfo(char: "\u{2303}", label: "Control", finger: .leftPinky, row: .modifiers, keyType: .modifier, widthMultiplier: 1.25),
        KeyInfo(char: "\u{232B}", label: "Delete", finger: .rightPinky, row: .modifiers, keyType: .modifier, widthMultiplier: 1.5),
        KeyInfo(char: "\u{21A9}", label: "Return", finger: .rightPinky, row: .modifiers, keyType: .modifier, widthMultiplier: 1.75),
    ]

    // Legacy simple layout for basic lessons
    static let qwerty: [[KeyInfo]] = [
        appleKeyboard[1].filter { $0.char.isLetter }, // Top row letters only
        appleKeyboard[2].filter { $0.char.isLetter || $0.char == ";" }, // Home row
        appleKeyboard[3].filter { $0.char.isLetter || ",./".contains($0.char) }, // Bottom row
        appleKeyboard[4] // Space
    ]

    static var allKeys: [KeyInfo] {
        appleKeyboard.flatMap { $0 }
    }

    static var allKeysIncludingModifiers: [KeyInfo] {
        allKeys + modifierKeys
    }

    static func keyInfo(for char: Character) -> KeyInfo? {
        let upperChar = char.uppercased().first ?? char
        // Check main character
        if let key = allKeys.first(where: { $0.char == upperChar || $0.char == char }) {
            return key
        }
        // Check shift characters
        if let key = allKeys.first(where: { $0.shiftChar == char }) {
            return key
        }
        return nil
    }

    static func finger(for char: Character) -> Finger? {
        keyInfo(for: char)?.finger
    }

    static func requiresShift(_ char: Character) -> Bool {
        // Uppercase letters
        if char.isLetter && char.isUppercase {
            return true
        }
        // Shift symbols
        let shiftSymbols: Set<Character> = ["!", "@", "#", "$", "%", "^", "&", "*", "(", ")", "_", "+", "{", "}", "|", ":", "\"", "<", ">", "?", "~"]
        return shiftSymbols.contains(char)
    }

    // Get the base character (for Shift combinations)
    static func baseCharacter(for char: Character) -> Character {
        if char.isLetter {
            return char.lowercased().first ?? char
        }
        // Find the key where this is the shift character
        if let key = allKeys.first(where: { $0.shiftChar == char }) {
            return key.char
        }
        return char
    }
}

// Shift character mappings
extension KeyboardLayout {
    static let shiftMappings: [Character: Character] = [
        "`": "~", "1": "!", "2": "@", "3": "#", "4": "$", "5": "%",
        "6": "^", "7": "&", "8": "*", "9": "(", "0": ")", "-": "_",
        "=": "+", "[": "{", "]": "}", "\\": "|", ";": ":", "'": "\"",
        ",": "<", ".": ">", "/": "?"
    ]

    static func shiftCharacter(for char: Character) -> Character? {
        if char.isLetter {
            return char.uppercased().first
        }
        return shiftMappings[char]
    }
}

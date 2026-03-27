import SwiftUI

struct KeyboardView: View {
    let highlightedKey: Character?
    let pressedKey: Character?
    let showFingerColors: Bool
    let size: KeyboardSize
    let showFullKeyboard: Bool
    let shiftActive: Bool
    var onKeyTap: ((Character) -> Void)?
    var onBackspace: (() -> Void)?

    enum KeyboardSize {
        case compact
        case regular
        case large

        var keySize: CGFloat {
            switch self {
            case .compact: return 40
            case .regular: return 50
            case .large: return 58
            }
        }

        var keySpacing: CGFloat {
            switch self {
            case .compact: return 4
            case .regular: return 6
            case .large: return 8
            }
        }

        var fontSize: CGFloat {
            switch self {
            case .compact: return 14
            case .regular: return 18
            case .large: return 22
            }
        }

        var secondaryFontSize: CGFloat {
            switch self {
            case .compact: return 10
            case .regular: return 12
            case .large: return 14
            }
        }

        var spaceBarWidth: CGFloat {
            switch self {
            case .compact: return 260
            case .regular: return 340
            case .large: return 420
            }
        }

        var rowOffset: CGFloat {
            switch self {
            case .compact: return 16
            case .regular: return 22
            case .large: return 28
            }
        }
    }

    init(
        highlightedKey: Character? = nil,
        pressedKey: Character? = nil,
        showFingerColors: Bool = true,
        size: KeyboardSize = .large,
        showFullKeyboard: Bool = true,
        shiftActive: Bool = false,
        onKeyTap: ((Character) -> Void)? = nil,
        onBackspace: (() -> Void)? = nil
    ) {
        self.highlightedKey = highlightedKey
        self.pressedKey = pressedKey
        self.showFingerColors = showFingerColors
        self.size = size
        self.showFullKeyboard = showFullKeyboard
        self.shiftActive = shiftActive
        self.onKeyTap = onKeyTap
        self.onBackspace = onBackspace
    }

    private var keyboardLayout: [[KeyInfo]] {
        showFullKeyboard ? KeyboardLayout.appleKeyboard : KeyboardLayout.qwerty
    }

    var body: some View {
        VStack(spacing: size.keySpacing) {
            // Main keyboard rows
            ForEach(0..<keyboardLayout.count, id: \.self) { rowIndex in
                if rowIndex == keyboardLayout.count - 1 {
                    // Bottom row with modifiers and space
                    bottomRow
                } else {
                    keyRow(rowIndex: rowIndex)
                }
            }

            // Finger legend
            FingerLegend()
                .padding(.top, 8)
        }
        .padding(16)
        .background(Color(.systemGray6))
        .cornerRadius(16)
        .shadow(color: .black.opacity(0.1), radius: 8, y: 4)
    }

    private func keyRow(rowIndex: Int) -> some View {
        HStack(spacing: size.keySpacing) {
            // Left modifier for this row
            if showFullKeyboard {
                leftModifier(for: rowIndex)
            }

            // Row offset for staggered layout
            if !showFullKeyboard {
                rowOffsetSpacer(for: rowIndex)
            }

            // Main keys
            ForEach(keyboardLayout[rowIndex]) { keyInfo in
                AppleKeyView(
                    keyInfo: keyInfo,
                    isHighlighted: isKeyHighlighted(keyInfo),
                    isPressed: isKeyPressed(keyInfo),
                    showFingerColor: showFingerColors,
                    size: size,
                    showShiftChar: shiftActive,
                    onTap: onKeyTap
                )
            }

            // Right modifier for this row
            if showFullKeyboard {
                rightModifier(for: rowIndex)
            }

            // Row offset for staggered layout (right side)
            if !showFullKeyboard {
                rowOffsetSpacer(for: rowIndex)
            }
        }
    }

    @ViewBuilder
    private func leftModifier(for rowIndex: Int) -> some View {
        switch rowIndex {
        case 0: // Number row - no left modifier, but add spacing
            Color.clear.frame(width: 0)
        case 1: // Top row - Tab
            ModifierKeyView(label: "Tab", symbol: "⇥", width: size.keySize * 1.5, size: size)
        case 2: // Home row - Caps Lock
            ModifierKeyView(label: "Caps", symbol: "⇪", width: size.keySize * 1.75, size: size, isActive: false)
        case 3: // Bottom row - Shift
            ModifierKeyView(label: "Shift", symbol: "⇧", width: size.keySize * 2.0, size: size, isActive: shiftActive)
        default:
            EmptyView()
        }
    }

    @ViewBuilder
    private func rightModifier(for rowIndex: Int) -> some View {
        switch rowIndex {
        case 0: // Number row - Delete
            ModifierKeyView(label: "Delete", symbol: "⌫", width: size.keySize * 1.5, size: size, onTap: onBackspace)
        case 1: // Top row - no right modifier for now
            Color.clear.frame(width: 0)
        case 2: // Home row - Return
            ModifierKeyView(label: "Return", symbol: "↩", width: size.keySize * 1.75, size: size)
        case 3: // Bottom row - Shift
            ModifierKeyView(label: "Shift", symbol: "⇧", width: size.keySize * 2.0, size: size, isActive: shiftActive)
        default:
            EmptyView()
        }
    }

    private var bottomRow: some View {
        HStack(spacing: size.keySpacing) {
            if showFullKeyboard {
                // Left modifiers
                ModifierKeyView(label: "Ctrl", symbol: "⌃", width: size.keySize * 1.25, size: size)
                ModifierKeyView(label: "Option", symbol: "⌥", width: size.keySize * 1.25, size: size)
                ModifierKeyView(label: "Cmd", symbol: "⌘", width: size.keySize * 1.25, size: size)
            }

            // Space bar
            SpaceBarKey(
                isHighlighted: highlightedKey == " ",
                isPressed: pressedKey == " ",
                showFingerColor: showFingerColors,
                size: size,
                onTap: { onKeyTap?(" ") }
            )

            if showFullKeyboard {
                // Right modifiers
                ModifierKeyView(label: "Cmd", symbol: "⌘", width: size.keySize * 1.25, size: size)
                ModifierKeyView(label: "Option", symbol: "⌥", width: size.keySize * 1.25, size: size)
            }
        }
    }

    private func rowOffsetSpacer(for rowIndex: Int) -> some View {
        let offset: CGFloat = switch rowIndex {
        case 1: size.rowOffset * 0.5  // Top row
        case 2: size.rowOffset        // Home row
        case 3: size.rowOffset * 1.5  // Bottom row
        default: 0
        }
        return Spacer().frame(width: offset)
    }

    private func isKeyHighlighted(_ keyInfo: KeyInfo) -> Bool {
        guard let key = highlightedKey else { return false }
        let upperKey = key.uppercased().first ?? key

        // Check main char
        if keyInfo.char == upperKey || keyInfo.char == key {
            return true
        }
        // Check shift char
        if let shiftChar = keyInfo.shiftChar, shiftChar == key {
            return true
        }
        return false
    }

    private func isKeyPressed(_ keyInfo: KeyInfo) -> Bool {
        guard let key = pressedKey else { return false }
        let upperKey = key.uppercased().first ?? key

        if keyInfo.char == upperKey || keyInfo.char == key {
            return true
        }
        if let shiftChar = keyInfo.shiftChar, shiftChar == key {
            return true
        }
        return false
    }
}

struct AppleKeyView: View {
    let keyInfo: KeyInfo
    let isHighlighted: Bool
    let isPressed: Bool
    let showFingerColor: Bool
    let size: KeyboardView.KeyboardSize
    let showShiftChar: Bool
    var onTap: ((Character) -> Void)?

    private var displayChar: String {
        if showShiftChar, let shiftChar = keyInfo.shiftChar {
            return String(shiftChar)
        }
        return keyInfo.label
    }

    var body: some View {
        let width = size.keySize * keyInfo.widthMultiplier

        ZStack {
            // Key background with 3D effect
            RoundedRectangle(cornerRadius: 8)
                .fill(backgroundColor)
                .frame(width: width, height: size.keySize)
                .shadow(color: .black.opacity(0.25), radius: isPressed ? 1 : 3, y: isPressed ? 1 : 2)

            // Key cap
            RoundedRectangle(cornerRadius: 6)
                .fill(keyCapColor)
                .frame(width: width - 3, height: size.keySize - 4)
                .offset(y: isPressed ? 0.5 : -1.5)

            VStack(spacing: 1) {
                // Shift character (smaller, top)
                if let shiftChar = keyInfo.shiftChar, !showShiftChar {
                    Text(String(shiftChar))
                        .font(.system(size: size.secondaryFontSize, weight: .medium, design: .rounded))
                        .foregroundColor(textColor.opacity(0.6))
                }

                // Main character
                Text(displayChar)
                    .font(.system(size: size.fontSize, weight: .semibold, design: .rounded))
                    .foregroundColor(textColor)

                // Home key indicator
                if keyInfo.isHomeKey {
                    RoundedRectangle(cornerRadius: 1)
                        .fill(Color.primary.opacity(0.5))
                        .frame(width: 10, height: 2)
                }
            }
            .offset(y: isPressed ? 0.5 : -1.5)
        }
        .scaleEffect(isPressed ? 0.96 : 1.0)
        .animation(.easeInOut(duration: 0.06), value: isPressed)
        .contentShape(Rectangle())
        .onTapGesture {
            let charToSend: Character
            if showShiftChar, let shiftChar = keyInfo.shiftChar {
                charToSend = shiftChar
            } else {
                charToSend = keyInfo.char
            }
            onTap?(charToSend)
        }
    }

    private var backgroundColor: Color {
        if isPressed {
            return Color.green.opacity(0.9)
        } else if isHighlighted {
            return keyInfo.finger.color
        } else if showFingerColor {
            return keyInfo.finger.color.opacity(0.35)
        }
        return Color(.systemGray4)
    }

    private var keyCapColor: Color {
        if isPressed {
            return Color.green.opacity(0.7)
        } else if isHighlighted {
            return keyInfo.finger.color.opacity(0.75)
        } else if showFingerColor {
            return keyInfo.finger.color.opacity(0.2)
        }
        return Color(.systemBackground)
    }

    private var textColor: Color {
        if isPressed || isHighlighted {
            return .white
        }
        return .primary
    }
}

struct ModifierKeyView: View {
    let label: String
    let symbol: String
    let width: CGFloat
    let size: KeyboardView.KeyboardSize
    var isActive: Bool = false
    var onTap: (() -> Void)?

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 8)
                .fill(isActive ? Color.blue.opacity(0.8) : Color(.systemGray5))
                .frame(width: width, height: size.keySize)
                .shadow(color: .black.opacity(0.2), radius: 2, y: 1)

            RoundedRectangle(cornerRadius: 6)
                .fill(isActive ? Color.blue.opacity(0.6) : Color(.systemGray6))
                .frame(width: width - 3, height: size.keySize - 4)
                .offset(y: -1)

            VStack(spacing: 2) {
                Text(symbol)
                    .font(.system(size: size.fontSize - 2))
                Text(label)
                    .font(.system(size: size.secondaryFontSize - 2, weight: .medium))
            }
            .foregroundColor(isActive ? .white : .secondary)
            .offset(y: -1)
        }
        .contentShape(Rectangle())
        .onTapGesture {
            onTap?()
        }
    }
}

struct SpaceBarKey: View {
    let isHighlighted: Bool
    let isPressed: Bool
    let showFingerColor: Bool
    let size: KeyboardView.KeyboardSize
    var onTap: (() -> Void)?

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 8)
                .fill(backgroundColor)
                .frame(width: size.spaceBarWidth, height: size.keySize)
                .shadow(color: .black.opacity(0.25), radius: isPressed ? 1 : 3, y: isPressed ? 1 : 2)

            RoundedRectangle(cornerRadius: 6)
                .fill(keyCapColor)
                .frame(width: size.spaceBarWidth - 3, height: size.keySize - 4)
                .offset(y: isPressed ? 0.5 : -1.5)

            Text("Space")
                .font(.system(size: size.fontSize - 2, weight: .medium))
                .foregroundColor(textColor)
                .offset(y: isPressed ? 0.5 : -1.5)
        }
        .scaleEffect(isPressed ? 0.98 : 1.0)
        .animation(.easeInOut(duration: 0.06), value: isPressed)
        .contentShape(Rectangle())
        .onTapGesture {
            onTap?()
        }
    }

    private var backgroundColor: Color {
        if isPressed {
            return Color.green.opacity(0.9)
        } else if isHighlighted {
            return Finger.thumb.color
        } else if showFingerColor {
            return Finger.thumb.color.opacity(0.35)
        }
        return Color(.systemGray4)
    }

    private var keyCapColor: Color {
        if isPressed {
            return Color.green.opacity(0.7)
        } else if isHighlighted {
            return Finger.thumb.color.opacity(0.75)
        } else if showFingerColor {
            return Finger.thumb.color.opacity(0.2)
        }
        return Color(.systemBackground)
    }

    private var textColor: Color {
        if isPressed || isHighlighted {
            return .white
        }
        return .primary
    }
}

struct FingerLegend: View {
    var body: some View {
        HStack(spacing: 20) {
            ForEach([Finger.leftPinky, .leftRing, .leftMiddle, .leftIndex, .thumb], id: \.self) { finger in
                HStack(spacing: 6) {
                    Circle()
                        .fill(finger.color)
                        .frame(width: 14, height: 14)
                    Text(finger.shortName)
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
        }
    }
}

extension Finger {
    var shortName: String {
        switch self {
        case .leftPinky, .rightPinky: return "Pinky"
        case .leftRing, .rightRing: return "Ring"
        case .leftMiddle, .rightMiddle: return "Middle"
        case .leftIndex, .rightIndex: return "Index"
        case .thumb: return "Thumb"
        }
    }
}

#Preview("Full Apple Keyboard") {
    VStack(spacing: 30) {
        KeyboardView(highlightedKey: "F", pressedKey: nil, size: .large, showFullKeyboard: true)
        KeyboardView(highlightedKey: "!", pressedKey: nil, size: .regular, showFullKeyboard: true, shiftActive: true)
    }
    .padding()
    .background(Color(.systemBackground))
}

#Preview("Simple Keyboard") {
    KeyboardView(highlightedKey: "J", pressedKey: "J", size: .large, showFullKeyboard: false)
        .padding()
}

import SwiftUI

struct TypingView: View {
    @State private var viewModel: TypingViewModel
    @State private var inputText: String = ""
    @State private var isResetting: Bool = false
    @Environment(\.dismiss) private var dismiss
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass
    @FocusState private var isTextFieldFocused: Bool

    let onComplete: (TypingSession) -> Void

    init(lesson: Lesson, onComplete: @escaping (TypingSession) -> Void) {
        _viewModel = State(initialValue: TypingViewModel(lesson: lesson))
        self.onComplete = onComplete
    }

    private var keyboardSize: KeyboardView.KeyboardSize {
        horizontalSizeClass == .regular ? .large : .regular
    }

    // Check if current character requires Shift
    private var requiresShift: Bool {
        guard let char = viewModel.currentCharacter else { return false }
        return KeyboardLayout.requiresShift(char)
    }

    // Show full keyboard for lessons with numbers/symbols
    private var showFullKeyboard: Bool {
        let chars = viewModel.lesson.keys
        return chars.contains { $0.isNumber || "!@#$%^&*()_+-=[]{}|;':\",./<>?`~\\".contains($0) }
    }

    var body: some View {
        GeometryReader { geometry in
            VStack(spacing: 0) {
                // Header with stats
                statsHeader
                    .padding()

                Divider()

                // Main content
                ScrollView {
                    VStack(spacing: 20) {
                        // Modifier hint (Shift indicator)
                        if requiresShift {
                            ShiftHintView()
                        }

                        // Finger hint
                        if let char = viewModel.currentCharacter,
                           let finger = KeyboardLayout.finger(for: char) {
                            FingerHintView(
                                finger: finger,
                                character: char,
                                requiresShift: requiresShift
                            )
                        }

                        // Text display
                        textDisplay
                            .frame(maxWidth: min(geometry.size.width - 80, 1000))

                        // Keyboard visualization (interactive)
                        KeyboardView(
                            highlightedKey: viewModel.currentCharacter,
                            pressedKey: viewModel.lastPressedKey,
                            size: keyboardSize,
                            showFullKeyboard: showFullKeyboard,
                            shiftActive: requiresShift,
                            onKeyTap: { char in
                                viewModel.handleKeyPress(char)
                            },
                            onBackspace: {
                                viewModel.handleBackspace()
                            }
                        )
                        .padding(.vertical, 8)

                        // Progress bar
                        progressBar
                            .frame(maxWidth: min(geometry.size.width - 80, 900))
                            .padding(.bottom, 20)
                    }
                    .padding(.horizontal, 24)
                    .padding(.top, 16)
                }
            }
        }
        .background(Color(.systemBackground))
        .navigationTitle(viewModel.lesson.title)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                HStack(spacing: 16) {
                    // Keyboard type toggle
                    Menu {
                        Button {
                            // Toggle handled by showFullKeyboard computed property
                        } label: {
                            Label("Full Keyboard", systemImage: "keyboard")
                        }
                    } label: {
                        Image(systemName: "keyboard")
                    }

                    Button {
                        viewModel.restart()
                    } label: {
                        Label("Restart", systemImage: "arrow.clockwise")
                    }
                    .keyboardShortcut("r", modifiers: .command)
                }
            }
        }
        .contentShape(Rectangle())
        .onTapGesture {
            isTextFieldFocused = true
        }
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                isTextFieldFocused = true
            }
        }
        .onChange(of: viewModel.lesson.id) {
            inputText = ""
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                isTextFieldFocused = true
            }
        }
        .sheet(isPresented: .init(
            get: { viewModel.isExerciseCompleted && !viewModel.isCompleted },
            set: { _ in }
        )) {
            exerciseCompleteSheet
                .presentationDetents([.medium])
        }
        .sheet(isPresented: .init(
            get: { viewModel.isCompleted },
            set: { _ in }
        )) {
            lessonCompleteSheet
                .presentationDetents([.medium, .large])
        }
    }

    private var statsHeader: some View {
        HStack(spacing: 0) {
            // Lesson info
            VStack(alignment: .leading, spacing: 4) {
                Text(viewModel.lesson.title)
                    .font(.headline)
                Text("Exercise \(viewModel.exerciseProgress)")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }

            Spacer()

            // Stats
            HStack(spacing: 32) {
                StatBox(
                    title: "WPM",
                    value: String(format: "%.0f", viewModel.wpm),
                    icon: "speedometer"
                )
                StatBox(
                    title: "Accuracy",
                    value: String(format: "%.0f%%", viewModel.accuracy),
                    icon: "target"
                )
                StatBox(
                    title: "Time",
                    value: formatTime(viewModel.elapsedTime),
                    icon: "clock"
                )
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(16)
    }

    private var textDisplay: some View {
        VStack(alignment: .center, spacing: 16) {
            Text("Tap here and start typing")
                .font(.subheadline)
                .foregroundColor(.secondary)

            TextDisplayView(
                text: viewModel.currentText,
                typedText: viewModel.typedText,
                currentPosition: viewModel.currentPosition,
                errors: viewModel.errors
            )
            .frame(minHeight: 60)

            // Hidden text field for keyboard input
            TextField("", text: $inputText)
                .focused($isTextFieldFocused)
                .autocorrectionDisabled()
                .textInputAutocapitalization(.never)
                .opacity(0.01)
                .frame(width: 1, height: 1)
                .onChange(of: inputText) { oldValue, newValue in
                    handleTextInput(oldValue: oldValue, newValue: newValue)
                }
        }
        .padding(24)
        .background(Color(.systemGray6))
        .cornerRadius(16)
        .onTapGesture {
            isTextFieldFocused = true
        }
    }

    private func handleTextInput(oldValue: String, newValue: String) {
        // Ignore changes caused by our reset
        if isResetting {
            isResetting = false
            return
        }

        if newValue.count > oldValue.count {
            // Character added - process each new character
            let newChars = newValue.dropFirst(oldValue.count)
            for char in newChars {
                viewModel.handleKeyPress(char)
            }
        } else if newValue.count < oldValue.count && !oldValue.isEmpty {
            // Character deleted (backspace) - only if not resetting
            viewModel.handleBackspace()
        }

        // Reset input to avoid accumulation
        if !newValue.isEmpty {
            isResetting = true
            inputText = ""
        }
    }

    private var progressBar: some View {
        VStack(spacing: 8) {
            ProgressView(value: viewModel.progress)
                .progressViewStyle(.linear)
                .tint(.blue)
                .scaleEffect(y: 2)

            Text("\(Int(viewModel.progress * 100))% complete")
                .font(.caption)
                .foregroundColor(.secondary)
        }
    }

    private var exerciseCompleteSheet: some View {
        VStack(spacing: 24) {
            Image(systemName: "checkmark.circle.fill")
                .font(.system(size: 72))
                .foregroundColor(.green)

            Text("Exercise Complete!")
                .font(.largeTitle)
                .fontWeight(.bold)

            HStack(spacing: 40) {
                ResultStat(title: "WPM", value: String(format: "%.0f", viewModel.wpm), color: .blue)
                ResultStat(title: "Accuracy", value: String(format: "%.0f%%", viewModel.accuracy), color: .green)
            }

            Button(action: {
                viewModel.nextExercise()
            }) {
                Label("Next Exercise", systemImage: "arrow.right")
                    .font(.headline)
                    .foregroundColor(.white)
                    .frame(width: 220, height: 50)
                    .background(Color.blue)
                    .cornerRadius(12)
            }
            .keyboardShortcut(.return, modifiers: [])
        }
        .padding(40)
    }

    private var lessonCompleteSheet: some View {
        VStack(spacing: 24) {
            Image(systemName: "trophy.fill")
                .font(.system(size: 80))
                .foregroundColor(.yellow)
                .shadow(color: .yellow.opacity(0.5), radius: 20)

            Text("Lesson Complete!")
                .font(.largeTitle)
                .fontWeight(.bold)

            Text(viewModel.lesson.title)
                .font(.title3)
                .foregroundColor(.secondary)

            HStack(spacing: 32) {
                ResultStat(title: "WPM", value: String(format: "%.0f", viewModel.wpm), color: .blue)
                ResultStat(title: "Accuracy", value: String(format: "%.0f%%", viewModel.accuracy), color: .green)
                ResultStat(title: "Time", value: formatTime(viewModel.elapsedTime), color: .purple)
            }
            .padding()
            .background(Color(.systemGray6))
            .cornerRadius(16)

            Button(action: {
                let session = viewModel.createSession()
                onComplete(session)
                dismiss()
            }) {
                Label("Finish", systemImage: "checkmark")
                    .font(.headline)
                    .foregroundColor(.white)
                    .frame(width: 220, height: 50)
                    .background(Color.green)
                    .cornerRadius(12)
            }
            .keyboardShortcut(.return, modifiers: [])
        }
        .padding(40)
    }

    private func handleKeyPress(_ keyPress: KeyPress) {
        if keyPress.key == .delete {
            viewModel.handleBackspace()
        } else if keyPress.key == .escape {
            // Ignore escape
        } else if keyPress.key == .return {
            // Ignore return during typing (used for sheets)
        } else if let char = keyPress.characters.first {
            viewModel.handleKeyPress(char)
        }
    }

    private func formatTime(_ interval: TimeInterval) -> String {
        let minutes = Int(interval) / 60
        let seconds = Int(interval) % 60
        return String(format: "%d:%02d", minutes, seconds)
    }
}

struct StatBox: View {
    let title: String
    let value: String
    let icon: String

    var body: some View {
        VStack(spacing: 6) {
            Image(systemName: icon)
                .font(.caption)
                .foregroundColor(.secondary)
            Text(value)
                .font(.title2)
                .fontWeight(.bold)
                .monospacedDigit()
            Text(title)
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .frame(minWidth: 80)
    }
}

struct ResultStat: View {
    let title: String
    let value: String
    let color: Color

    var body: some View {
        VStack(spacing: 8) {
            Text(value)
                .font(.system(size: 36, weight: .bold, design: .rounded))
                .foregroundColor(color)
            Text(title)
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
    }
}

struct ShiftHintView: View {
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: "shift.fill")
                .font(.title2)
                .foregroundColor(.blue)

            Text("Hold **Shift** for this character")
                .font(.subheadline)
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 12)
        .background(Color.blue.opacity(0.15))
        .cornerRadius(12)
    }
}

struct FingerHintView: View {
    let finger: Finger
    let character: Character
    var requiresShift: Bool = false

    var body: some View {
        HStack(spacing: 12) {
            Circle()
                .fill(finger.color)
                .frame(width: 20, height: 20)

            if requiresShift {
                Text("Hold **Shift** + use your **\(finger.name.lowercased())** to press")
                    .font(.subheadline)
            } else {
                Text("Use your **\(finger.name.lowercased())** to press")
                    .font(.subheadline)
            }

            Text(String(character).uppercased())
                .font(.system(size: 20, weight: .bold, design: .monospaced))
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .background(finger.color.opacity(0.2))
                .cornerRadius(8)
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 12)
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}

struct TextDisplayView: View {
    let text: String
    let typedText: String
    let currentPosition: Int
    let errors: [Int]

    var body: some View {
        // Wrap text for longer strings
        FlowLayout(spacing: 2) {
            ForEach(Array(text.enumerated()), id: \.offset) { index, char in
                Text(String(char))
                    .font(.system(size: 28, weight: .medium, design: .monospaced))
                    .foregroundColor(colorForCharacter(at: index))
                    .padding(.vertical, 4)
                    .padding(.horizontal, 1)
                    .background(backgroundForCharacter(at: index))
                    .cornerRadius(4)
            }
        }
        .frame(maxWidth: .infinity, alignment: .center)
    }

    private func colorForCharacter(at index: Int) -> Color {
        if index < currentPosition {
            if errors.contains(index) {
                return .red
            }
            return .green
        } else if index == currentPosition {
            return .primary
        }
        return Color(.systemGray3)
    }

    private func backgroundForCharacter(at index: Int) -> Color {
        if index == currentPosition {
            return Color.blue.opacity(0.3)
        }
        return .clear
    }
}

// Flow layout for wrapping text
struct FlowLayout: Layout {
    var spacing: CGFloat = 4

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let result = arrangeSubviews(proposal: proposal, subviews: subviews)
        return result.size
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        let result = arrangeSubviews(proposal: proposal, subviews: subviews)

        for (index, frame) in result.frames.enumerated() {
            subviews[index].place(
                at: CGPoint(x: bounds.minX + frame.origin.x, y: bounds.minY + frame.origin.y),
                proposal: ProposedViewSize(frame.size)
            )
        }
    }

    private func arrangeSubviews(proposal: ProposedViewSize, subviews: Subviews) -> (size: CGSize, frames: [CGRect]) {
        let maxWidth = proposal.width ?? .infinity
        var frames: [CGRect] = []
        var currentX: CGFloat = 0
        var currentY: CGFloat = 0
        var lineHeight: CGFloat = 0
        var totalWidth: CGFloat = 0

        for subview in subviews {
            let size = subview.sizeThatFits(.unspecified)

            if currentX + size.width > maxWidth && currentX > 0 {
                currentX = 0
                currentY += lineHeight + spacing
                lineHeight = 0
            }

            frames.append(CGRect(origin: CGPoint(x: currentX, y: currentY), size: size))
            lineHeight = max(lineHeight, size.height)
            currentX += size.width + spacing
            totalWidth = max(totalWidth, currentX)
        }

        return (CGSize(width: totalWidth, height: currentY + lineHeight), frames)
    }
}

#Preview {
    NavigationStack {
        TypingView(lesson: LessonData.lessons[0]) { _ in }
    }
}

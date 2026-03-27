import SwiftUI
import Observation

@Observable
class TypingViewModel {
    // Current lesson and exercise
    let lesson: Lesson
    private(set) var currentExerciseIndex: Int = 0
    private(set) var currentText: String = ""

    // Typing state
    private(set) var typedText: String = ""
    private(set) var currentPosition: Int = 0
    private(set) var errors: [Int] = []
    private(set) var lastPressedKey: Character?

    // Session stats
    private(set) var startTime: Date?
    private(set) var totalKeystrokes: Int = 0
    private(set) var correctKeystrokes: Int = 0

    // Status
    private(set) var isCompleted: Bool = false
    private(set) var isExerciseCompleted: Bool = false

    var currentCharacter: Character? {
        guard currentPosition < currentText.count else { return nil }
        return currentText[currentText.index(currentText.startIndex, offsetBy: currentPosition)]
    }

    var wpm: Double {
        guard let start = startTime else { return 0 }
        let elapsedMinutes = Date().timeIntervalSince(start) / 60.0
        guard elapsedMinutes > 0 else { return 0 }
        // Standard: 5 characters = 1 word
        let words = Double(correctKeystrokes) / 5.0
        return words / elapsedMinutes
    }

    var accuracy: Double {
        guard totalKeystrokes > 0 else { return 100 }
        return (Double(correctKeystrokes) / Double(totalKeystrokes)) * 100
    }

    var elapsedTime: TimeInterval {
        guard let start = startTime else { return 0 }
        return Date().timeIntervalSince(start)
    }

    var progress: Double {
        guard !currentText.isEmpty else { return 0 }
        return Double(currentPosition) / Double(currentText.count)
    }

    var exerciseProgress: String {
        "\(currentExerciseIndex + 1)/\(lesson.exercises.count)"
    }

    init(lesson: Lesson) {
        self.lesson = lesson
        loadExercise(at: 0)
    }

    private func loadExercise(at index: Int) {
        guard index < lesson.exercises.count else {
            isCompleted = true
            return
        }

        currentExerciseIndex = index
        currentText = lesson.exercises[index]
        typedText = ""
        currentPosition = 0
        errors = []
        isExerciseCompleted = false
    }

    func handleKeyPress(_ key: Character) {
        // Start timer on first keystroke
        if startTime == nil {
            startTime = Date()
        }

        lastPressedKey = key
        totalKeystrokes += 1

        guard currentPosition < currentText.count else { return }

        let expectedChar = currentCharacter

        if key == expectedChar {
            // Correct keystroke
            correctKeystrokes += 1
            typedText.append(key)
            currentPosition += 1

            // Check if exercise is completed
            if currentPosition >= currentText.count {
                isExerciseCompleted = true
            }
        } else {
            // Error - mark position but don't advance
            if !errors.contains(currentPosition) {
                errors.append(currentPosition)
            }
        }

        // Clear pressed key after short delay
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) { [weak self] in
            self?.lastPressedKey = nil
        }
    }

    func handleBackspace() {
        guard currentPosition > 0 else { return }

        currentPosition -= 1
        typedText.removeLast()
        errors.removeAll { $0 == currentPosition }
        totalKeystrokes += 1
    }

    func nextExercise() {
        loadExercise(at: currentExerciseIndex + 1)
    }

    func restart() {
        loadExercise(at: 0)
        startTime = nil
        totalKeystrokes = 0
        correctKeystrokes = 0
        isCompleted = false
    }

    func createSession() -> TypingSession {
        TypingSession(
            lessonId: lesson.id,
            wpm: wpm,
            accuracy: accuracy,
            duration: elapsedTime,
            totalCharacters: totalKeystrokes,
            correctCharacters: correctKeystrokes
        )
    }
}

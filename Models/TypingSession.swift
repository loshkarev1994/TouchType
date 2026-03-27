import Foundation

struct TypingSession: Identifiable, Codable {
    let id: UUID
    let lessonId: UUID
    let date: Date
    let wpm: Double
    let accuracy: Double
    let duration: TimeInterval
    let totalCharacters: Int
    let correctCharacters: Int

    init(
        id: UUID = UUID(),
        lessonId: UUID,
        date: Date = Date(),
        wpm: Double,
        accuracy: Double,
        duration: TimeInterval,
        totalCharacters: Int,
        correctCharacters: Int
    ) {
        self.id = id
        self.lessonId = lessonId
        self.date = date
        self.wpm = wpm
        self.accuracy = accuracy
        self.duration = duration
        self.totalCharacters = totalCharacters
        self.correctCharacters = correctCharacters
    }
}

struct UserProgress: Codable {
    var completedLessons: Set<UUID>
    var sessions: [TypingSession]
    var totalPracticeTime: TimeInterval
    var currentStreak: Int
    var lastPracticeDate: Date?

    init() {
        self.completedLessons = []
        self.sessions = []
        self.totalPracticeTime = 0
        self.currentStreak = 0
        self.lastPracticeDate = nil
    }

    var averageWPM: Double {
        guard !sessions.isEmpty else { return 0 }
        return sessions.map(\.wpm).reduce(0, +) / Double(sessions.count)
    }

    var averageAccuracy: Double {
        guard !sessions.isEmpty else { return 0 }
        return sessions.map(\.accuracy).reduce(0, +) / Double(sessions.count)
    }

    var bestWPM: Double {
        sessions.map(\.wpm).max() ?? 0
    }

    mutating func addSession(_ session: TypingSession) {
        sessions.append(session)
        totalPracticeTime += session.duration
        updateStreak()
    }

    mutating func markLessonCompleted(_ lessonId: UUID) {
        completedLessons.insert(lessonId)
    }

    private mutating func updateStreak() {
        let calendar = Calendar.current
        let today = calendar.startOfDay(for: Date())

        if let lastDate = lastPracticeDate {
            let lastDay = calendar.startOfDay(for: lastDate)
            let daysDiff = calendar.dateComponents([.day], from: lastDay, to: today).day ?? 0

            if daysDiff == 1 {
                currentStreak += 1
            } else if daysDiff > 1 {
                currentStreak = 1
            }
        } else {
            currentStreak = 1
        }

        lastPracticeDate = Date()
    }
}

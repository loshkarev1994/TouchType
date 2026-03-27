import SwiftUI

struct StatsView: View {
    let progress: UserProgress
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass

    private var isRegularWidth: Bool {
        horizontalSizeClass == .regular
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                // Overview cards
                if isRegularWidth {
                    LazyVGrid(columns: [
                        GridItem(.flexible()),
                        GridItem(.flexible()),
                        GridItem(.flexible()),
                        GridItem(.flexible())
                    ], spacing: 16) {
                        overviewCards
                    }
                } else {
                    LazyVGrid(columns: [
                        GridItem(.flexible()),
                        GridItem(.flexible())
                    ], spacing: 16) {
                        overviewCards
                    }
                }

                // Streak card
                streakCard

                // Progress card
                progressCard

                // Recent sessions
                if !progress.sessions.isEmpty {
                    recentSessionsCard
                }
            }
            .padding()
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle("Statistics")
    }

    @ViewBuilder
    private var overviewCards: some View {
        LargeStatCard(
            title: "Average WPM",
            value: String(format: "%.0f", progress.averageWPM),
            icon: "speedometer",
            color: .blue
        )
        LargeStatCard(
            title: "Best WPM",
            value: String(format: "%.0f", progress.bestWPM),
            icon: "trophy.fill",
            color: .yellow
        )
        LargeStatCard(
            title: "Accuracy",
            value: String(format: "%.0f%%", progress.averageAccuracy),
            icon: "target",
            color: .green
        )
        LargeStatCard(
            title: "Practice Time",
            value: formatTotalTime(progress.totalPracticeTime),
            icon: "clock.fill",
            color: .purple
        )
    }

    private var streakCard: some View {
        HStack(spacing: 20) {
            // Flame icon
            ZStack {
                Circle()
                    .fill(Color.orange.opacity(0.2))
                    .frame(width: 80, height: 80)

                Image(systemName: "flame.fill")
                    .font(.system(size: 36))
                    .foregroundColor(.orange)
            }

            VStack(alignment: .leading, spacing: 8) {
                Text("\(progress.currentStreak) day streak")
                    .font(.title)
                    .fontWeight(.bold)

                if let lastDate = progress.lastPracticeDate {
                    Text("Last practice: \(lastDate, style: .relative) ago")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                } else {
                    Text("Start your streak today!")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
            }

            Spacer()

            // Streak calendar preview (last 7 days)
            HStack(spacing: 6) {
                ForEach(0..<7, id: \.self) { dayOffset in
                    let isActive = dayOffset < progress.currentStreak
                    Circle()
                        .fill(isActive ? Color.orange : Color(.systemGray4))
                        .frame(width: 12, height: 12)
                }
            }
        }
        .padding(24)
        .background(Color(.systemBackground))
        .cornerRadius(16)
    }

    private var progressCard: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Text("Course Progress")
                    .font(.headline)
                Spacer()
                Text("\(progress.completedLessons.count)/\(LessonData.lessons.count)")
                    .font(.title3)
                    .fontWeight(.semibold)
                    .foregroundColor(.blue)
            }

            ProgressView(value: Double(progress.completedLessons.count) / Double(LessonData.lessons.count))
                .tint(.blue)
                .scaleEffect(y: 2)

            HStack {
                Label("\(progress.completedLessons.count) lessons completed", systemImage: "checkmark.circle.fill")
                    .foregroundColor(.green)
                Spacer()
                Label("\(progress.sessions.count) total sessions", systemImage: "clock.arrow.circlepath")
                    .foregroundColor(.secondary)
            }
            .font(.subheadline)
        }
        .padding(24)
        .background(Color(.systemBackground))
        .cornerRadius(16)
    }

    private var recentSessionsCard: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Text("Recent Sessions")
                    .font(.headline)
                Spacer()
                Text("\(progress.sessions.count) total")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }

            Divider()

            ForEach(progress.sessions.suffix(10).reversed()) { session in
                SessionRow(session: session, lessonTitle: lessonTitle(for: session.lessonId))
                if session.id != progress.sessions.last?.id {
                    Divider()
                }
            }
        }
        .padding(24)
        .background(Color(.systemBackground))
        .cornerRadius(16)
    }

    private func lessonTitle(for id: UUID) -> String {
        LessonData.lessons.first { $0.id == id }?.title ?? "Unknown Lesson"
    }

    private func formatTotalTime(_ interval: TimeInterval) -> String {
        let hours = Int(interval) / 3600
        let minutes = (Int(interval) % 3600) / 60

        if hours > 0 {
            return "\(hours)h \(minutes)m"
        } else if minutes > 0 {
            return "\(minutes)m"
        } else {
            return "0m"
        }
    }
}

struct LargeStatCard: View {
    let title: String
    let value: String
    let icon: String
    let color: Color

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Image(systemName: icon)
                    .font(.title2)
                    .foregroundColor(color)
                Spacer()
            }

            Text(value)
                .font(.system(size: 36, weight: .bold, design: .rounded))

            Text(title)
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
        .padding(20)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(.systemBackground))
        .cornerRadius(16)
    }
}

struct SessionRow: View {
    let session: TypingSession
    let lessonTitle: String

    var body: some View {
        HStack(spacing: 16) {
            VStack(alignment: .leading, spacing: 4) {
                Text(lessonTitle)
                    .font(.subheadline)
                    .fontWeight(.medium)
                HStack(spacing: 8) {
                    Text(session.date, style: .date)
                    Text("at")
                    Text(session.date, style: .time)
                }
                .font(.caption)
                .foregroundColor(.secondary)
            }

            Spacer()

            HStack(spacing: 24) {
                VStack(alignment: .trailing, spacing: 2) {
                    Text(String(format: "%.0f", session.wpm))
                        .font(.title3)
                        .fontWeight(.semibold)
                        .foregroundColor(.blue)
                    Text("WPM")
                        .font(.caption2)
                        .foregroundColor(.secondary)
                }

                VStack(alignment: .trailing, spacing: 2) {
                    Text(String(format: "%.0f%%", session.accuracy))
                        .font(.title3)
                        .fontWeight(.semibold)
                        .foregroundColor(.green)
                    Text("Accuracy")
                        .font(.caption2)
                        .foregroundColor(.secondary)
                }

                VStack(alignment: .trailing, spacing: 2) {
                    Text(formatDuration(session.duration))
                        .font(.title3)
                        .fontWeight(.semibold)
                    Text("Duration")
                        .font(.caption2)
                        .foregroundColor(.secondary)
                }
            }
        }
        .padding(.vertical, 8)
    }

    private func formatDuration(_ interval: TimeInterval) -> String {
        let minutes = Int(interval) / 60
        let seconds = Int(interval) % 60
        return String(format: "%d:%02d", minutes, seconds)
    }
}

#Preview {
    NavigationStack {
        StatsView(progress: {
            var p = UserProgress()
            p.currentStreak = 5
            p.lastPracticeDate = Date()
            return p
        }())
    }
}

import SwiftUI

struct ContentView: View {
    @State private var progress: UserProgress
    @State private var selectedLesson: Lesson?
    @State private var navigationPath = NavigationPath()

    init() {
        _progress = State(initialValue: ProgressStorage.shared.load())
    }

    var body: some View {
        NavigationSplitView {
            // Sidebar with lessons
            List(selection: $selectedLesson) {
                Section {
                    ProgressHeaderSimple(
                        completed: progress.completedLessons.count,
                        total: LessonData.lessons.count
                    )
                }

                ForEach(LessonData.lessons) { lesson in
                    LessonRowSimple(
                        lesson: lesson,
                        isCompleted: progress.completedLessons.contains(lesson.id)
                    )
                    .tag(lesson)
                }
            }
            .listStyle(.sidebar)
            .navigationTitle("TouchType")
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    NavigationLink(destination: StatsView(progress: progress)) {
                        Image(systemName: "chart.bar.fill")
                    }
                }
            }
        } detail: {
            if let lesson = selectedLesson {
                TypingView(lesson: lesson, onComplete: handleLessonComplete)
                    .id(lesson.id)
            } else {
                ContentUnavailableView(
                    "Select a Lesson",
                    systemImage: "keyboard",
                    description: Text("Choose a lesson from the list to start practicing")
                )
            }
        }
    }

    private func handleLessonComplete(_ session: TypingSession) {
        progress.addSession(session)
        progress.markLessonCompleted(session.lessonId)
        ProgressStorage.shared.save(progress)
        selectedLesson = nil
    }
}

struct ProgressHeaderSimple: View {
    let completed: Int
    let total: Int

    var body: some View {
        HStack {
            Text("Progress: \(completed)/\(total)")
                .font(.headline)
            Spacer()
            Text("\(Int(Double(completed) / Double(max(total, 1)) * 100))%")
                .foregroundColor(.blue)
                .fontWeight(.bold)
        }
    }
}

struct LessonRowSimple: View {
    let lesson: Lesson
    let isCompleted: Bool

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: isCompleted ? "checkmark.circle.fill" : "circle")
                .foregroundColor(isCompleted ? .green : .secondary)
                .font(.title2)

            VStack(alignment: .leading, spacing: 4) {
                Text(lesson.title)
                    .font(.headline)
                Text(lesson.description)
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .lineLimit(1)
            }
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    ContentView()
}

import SwiftUI

struct LessonListView: View {
    let lessons: [Lesson]
    let completedLessons: Set<UUID>
    @Binding var selectedLesson: Lesson?
    let onLessonComplete: (TypingSession) -> Void

    private var groupedLessons: [(String, [IndexedLesson])] {
        let indexed = lessons.enumerated().map { IndexedLesson(index: $0.offset, lesson: $0.element) }

        return [
            ("Home Row", indexed.filter { $0.lesson.title.contains("Home Row") }),
            ("Top Row", indexed.filter { $0.lesson.title.contains("Top Row") }),
            ("Bottom Row", indexed.filter { $0.lesson.title.contains("Bottom Row") }),
            ("Practice", indexed.filter {
                !$0.lesson.title.contains("Home Row") &&
                !$0.lesson.title.contains("Top Row") &&
                !$0.lesson.title.contains("Bottom Row")
            })
        ].filter { !$0.1.isEmpty }
    }

    var body: some View {
        List {
            progressSection
            lessonSections
        }
        .listStyle(.sidebar)
        .navigationTitle("Lessons")
        .toolbar {
            toolbarContent
        }
    }

    private var progressSection: some View {
        Section {
            ProgressHeader(
                completed: completedLessons.count,
                total: lessons.count
            )
        }
    }

    private var lessonSections: some View {
        ForEach(groupedLessons, id: \.0) { group, indexedLessons in
            Section(group) {
                ForEach(indexedLessons) { item in
                    lessonButton(for: item)
                }
            }
        }
    }

    private func lessonButton(for item: IndexedLesson) -> some View {
        LessonRow(
            lesson: item.lesson,
            number: item.index + 1,
            isCompleted: completedLessons.contains(item.lesson.id),
            isSelected: selectedLesson?.id == item.lesson.id
        )
        .contentShape(Rectangle())
        .onTapGesture {
            selectedLesson = item.lesson
        }
    }

    private var toolbarContent: some ToolbarContent {
        ToolbarItem(placement: .primaryAction) {
            Menu {
                Button {
                    if let first = lessons.first(where: { !completedLessons.contains($0.id) }) {
                        selectedLesson = first
                    }
                } label: {
                    Label("Continue Learning", systemImage: "play.fill")
                }

                Button {
                    selectedLesson = lessons.first
                } label: {
                    Label("Start from Beginning", systemImage: "arrow.counterclockwise")
                }
            } label: {
                Image(systemName: "play.circle.fill")
                    .font(.title2)
            }
        }
    }
}

struct IndexedLesson: Identifiable {
    let index: Int
    let lesson: Lesson
    var id: UUID { lesson.id }
}

struct ProgressHeader: View {
    let completed: Int
    let total: Int

    var progress: Double {
        guard total > 0 else { return 0 }
        return Double(completed) / Double(total)
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Your Progress")
                        .font(.headline)
                    Text("\(completed) of \(total) lessons completed")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                Spacer()
                Text("\(Int(progress * 100))%")
                    .font(.title)
                    .fontWeight(.bold)
                    .foregroundColor(.blue)
            }

            ProgressView(value: progress)
                .tint(.blue)
        }
        .padding(.vertical, 8)
    }
}

struct LessonRow: View {
    let lesson: Lesson
    let number: Int
    let isCompleted: Bool
    var isSelected: Bool = false

    var body: some View {
        HStack(spacing: 16) {
            // Lesson number badge
            ZStack {
                Circle()
                    .fill(badgeColor)
                    .frame(width: 48, height: 48)

                if isCompleted {
                    Image(systemName: "checkmark")
                        .font(.headline)
                        .foregroundColor(.white)
                } else {
                    Text("\(number)")
                        .font(.headline)
                        .foregroundColor(.white)
                }
            }

            VStack(alignment: .leading, spacing: 6) {
                Text(lesson.title)
                    .font(.headline)
                    .foregroundColor(isSelected ? .blue : .primary)

                Text(lesson.description)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .lineLimit(2)

                // Keys preview
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 6) {
                        ForEach(Array(lesson.keys.prefix(12)), id: \.self) { key in
                            Text(String(key))
                                .font(.system(size: 14, weight: .medium, design: .monospaced))
                                .padding(.horizontal, 8)
                                .padding(.vertical, 4)
                                .background(Color(.systemGray5))
                                .cornerRadius(6)
                        }
                        if lesson.keys.count > 12 {
                            Text("+\(lesson.keys.count - 12)")
                                .font(.system(size: 12))
                                .foregroundColor(.secondary)
                        }
                    }
                }
            }

            Spacer()

            if isSelected {
                Image(systemName: "chevron.right.circle.fill")
                    .font(.title2)
                    .foregroundColor(.blue)
            }
        }
        .padding(.vertical, 12)
        .contentShape(Rectangle())
    }

    private var badgeColor: Color {
        if isSelected {
            return .blue
        } else if isCompleted {
            return .green
        }
        return Color(.systemGray3)
    }
}

#Preview {
    NavigationSplitView {
        Text("Sidebar")
    } content: {
        LessonListView(
            lessons: LessonData.lessons,
            completedLessons: [LessonData.lessons[0].id],
            selectedLesson: .constant(nil),
            onLessonComplete: { _ in }
        )
    } detail: {
        Text("Detail")
    }
}

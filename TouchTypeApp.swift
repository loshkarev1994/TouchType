import SwiftUI

@main
struct TouchTypeApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .defaultSize(width: 1200, height: 900)
        .commands {
            // Custom keyboard shortcuts menu
            CommandGroup(replacing: .newItem) { }

            CommandMenu("Practice") {
                Button("Restart Lesson") {
                    NotificationCenter.default.post(name: .restartLesson, object: nil)
                }
                .keyboardShortcut("r", modifiers: .command)

                Divider()

                Button("Go to Lessons") {
                    NotificationCenter.default.post(name: .goToLessons, object: nil)
                }
                .keyboardShortcut("1", modifiers: .command)

                Button("Go to Statistics") {
                    NotificationCenter.default.post(name: .goToStats, object: nil)
                }
                .keyboardShortcut("2", modifiers: .command)

                Button("Go to Settings") {
                    NotificationCenter.default.post(name: .goToSettings, object: nil)
                }
                .keyboardShortcut("3", modifiers: .command)
            }
        }
    }
}

// Notification names for keyboard shortcuts
extension Notification.Name {
    static let restartLesson = Notification.Name("restartLesson")
    static let goToLessons = Notification.Name("goToLessons")
    static let goToStats = Notification.Name("goToStats")
    static let goToSettings = Notification.Name("goToSettings")
}

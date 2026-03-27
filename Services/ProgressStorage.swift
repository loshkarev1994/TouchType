import Foundation

class ProgressStorage {
    private let userDefaultsKey = "userProgress"

    static let shared = ProgressStorage()

    private init() {}

    func save(_ progress: UserProgress) {
        do {
            let data = try JSONEncoder().encode(progress)
            UserDefaults.standard.set(data, forKey: userDefaultsKey)
        } catch {
            print("Failed to save progress: \(error)")
        }
    }

    func load() -> UserProgress {
        guard let data = UserDefaults.standard.data(forKey: userDefaultsKey) else {
            return UserProgress()
        }

        do {
            return try JSONDecoder().decode(UserProgress.self, from: data)
        } catch {
            print("Failed to load progress: \(error)")
            return UserProgress()
        }
    }

    func reset() {
        UserDefaults.standard.removeObject(forKey: userDefaultsKey)
    }
}

import Foundation
import Observation

struct Capture: Identifiable, Codable {
    var id = UUID()
    var text: String
    var createdAt = Date()
    var isDone = false
}

/// Holds the captures and saves them to a JSON file on this device.
/// The app, the menu bar and Siri all use `CaptureStore.shared`.
@MainActor
@Observable
final class CaptureStore {
    static let shared = CaptureStore()

    private(set) var captures: [Capture] = []
    private let fileURL = URL.applicationSupportDirectory.appending(path: "captures.json")

    var openCount: Int { captures.filter { !$0.isDone }.count }

    private init() { load() }

    /// Returns false when the text is blank and nothing was added.
    @discardableResult
    func add(_ text: String) -> Bool {
        let text = text.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !text.isEmpty else { return false }
        captures.insert(Capture(text: text), at: 0)
        save()
        return true
    }

    func toggle(_ capture: Capture) {
        guard let index = captures.firstIndex(where: { $0.id == capture.id }) else { return }
        captures[index].isDone.toggle()
        save()
    }

    func delete(_ capture: Capture) {
        captures.removeAll { $0.id == capture.id }
        save()
    }

    private func load() {
        guard let data = try? Data(contentsOf: fileURL) else { return } // first launch
        do {
            captures = try JSONDecoder().decode([Capture].self, from: data)
        } catch {
            // `Capture` probably changed shape. Keep the old file so nothing is lost.
            print("Could not read captures: \(error)")
            let backup = fileURL.deletingPathExtension().appendingPathExtension("backup-\(UUID()).json")
            try? FileManager.default.moveItem(at: fileURL, to: backup)
        }
    }

    private func save() {
        do {
            try FileManager.default.createDirectory(at: .applicationSupportDirectory, withIntermediateDirectories: true)
            try JSONEncoder().encode(captures).write(to: fileURL, options: .atomic)
        } catch {
            print("Could not save captures: \(error)")
        }
    }
}

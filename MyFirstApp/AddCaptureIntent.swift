import AppIntents

/// Adds a capture from Siri, Shortcuts or Spotlight, without opening the app.
struct AddCaptureIntent: AppIntent {
    static let title: LocalizedStringResource = "Add Capture"
    static let description = IntentDescription("Saves a quick thought.")

    @Parameter(title: "Text", requestValueDialog: "What do you want to capture?")
    var text: String

    static var parameterSummary: some ParameterSummary {
        Summary("Capture \(\.$text)")
    }

    @MainActor
    func perform() async throws -> some IntentResult & ProvidesDialog {
        guard CaptureStore.shared.add(text) else {
            throw $text.needsValueError("What do you want to capture?")
        }
        return .result(dialog: "Captured.")
    }
}

/// Makes the intent available with no setup. Every phrase must contain the app name.
struct AppShortcuts: AppShortcutsProvider {
    static var appShortcuts: [AppShortcut] {
        AppShortcut(
            intent: AddCaptureIntent(),
            phrases: [
                "Add a capture in \(.applicationName)",
                "Capture a thought with \(.applicationName)",
            ],
            shortTitle: "Add Capture",
            systemImageName: "tray.and.arrow.down"
        )
    }
}

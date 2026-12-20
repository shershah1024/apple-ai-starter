# My First App

A small SwiftUI starter for building an iPhone and Mac app with an AI agent. One codebase, no third-party packages.

It already works as a Quick Capture app: type a thought, tick it off, and it stays saved on your device. You can also add one from Siri, Shortcuts or the Mac menu bar.

**You need:** a Mac with Xcode 16 or later, and an AI coding agent such as Claude Code, Codex or Cursor. Your agent also needs XcodeGen: `brew install xcodegen`.

## 1. Clone

```sh
git clone https://github.com/shershah1024/apple-ai-starter.git my-first-app
cd my-first-app
open MyFirstApp.xcodeproj
```

## 2. Run

**On your Mac:** choose **My Mac** at the top of Xcode and press **⌘R**. No Apple account needed.

**On your iPhone:**

1. Plug it in with USB and tap **Trust**.
2. On the iPhone, turn on **Settings › Privacy & Security › Developer Mode**. It restarts. If you don't see the option, open Xcode with the phone plugged in first.
3. In Xcode, add your Apple ID under **Settings › Accounts**. A free one works.
4. In `project.yml`, change `com.yourname.myfirstapp` to something unique and set `DEVELOPMENT_TEAM` to your Team ID. Then run `xcodegen generate`.
5. Choose your iPhone at the top of Xcode and press **⌘R**.
6. If the iPhone says "Untrusted Developer", allow it in **Settings › General › VPN & Device Management**.

*Can't find your Team ID? Pick your team in Xcode under **Signing & Capabilities**, then ask your agent: "Copy the team ID from the Xcode project into project.yml."*

## 3. Prompt your agent

Start your agent in this folder. It reads the rules in `AGENTS.md` (or `CLAUDE.md`) by itself. Try:

- "Change the theme to warm orange with sharper corners."
- "Turn this into a habit counter with daily streaks."
- "Add a Siri action that reads out my open captures."

All colors, fonts and spacing are in [`Theme.swift`](MyFirstApp/Theme.swift). Change that one file and the whole app changes.

## Add a local AI model

These run on the device, so they work offline and your data stays private.

| Option | Good for | Needs |
|---|---|---|
| **Foundation Models** | Summaries, tagging, rewriting with Apple's built-in model. Start here. | iOS 26 / macOS 26, with Apple Intelligence on |
| **MLX** ([mlx-swift](https://github.com/ml-explore/mlx-swift)) | Running open models such as Qwen, Gemma or Llama | Apple silicon, a Swift package, a model download. Use a real device, not the Simulator |
| **Core ML** | Your own or converted models: images, sound, text | A Core ML model file added to the app |

The smallest Foundation Models example:

```swift
import FoundationModels

@available(iOS 26, macOS 26, *)
func summarize(_ text: String) async throws -> String? {
    guard case .available = SystemLanguageModel.default.availability else { return nil }
    let session = LanguageModelSession(instructions: "Summarize in one short sentence.")
    return try await session.respond(to: text).content
}
```

Or ask your agent: "Add a Summarize button that uses Foundation Models, and hide it when the model is not available."

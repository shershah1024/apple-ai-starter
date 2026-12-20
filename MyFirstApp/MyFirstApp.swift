import SwiftUI

@main
struct MyFirstApp: App {
    #if os(macOS)
    @AppStorage("showMenuBarExtra") private var showMenuBarExtra = true
    #endif

    var body: some Scene {
        WindowGroup {
            ContentView()
                .tint(Theme.Colors.accent)
        }
        #if os(macOS)
        .defaultSize(width: Theme.Size.windowWidth, height: Theme.Size.windowHeight)
        #endif

        #if os(macOS)
        MenuBarExtra("My First App", systemImage: "tray.and.arrow.down", isInserted: $showMenuBarExtra) {
            MenuBarView()
                .tint(Theme.Colors.accent)
        }
        .menuBarExtraStyle(.window)
        #endif
    }
}

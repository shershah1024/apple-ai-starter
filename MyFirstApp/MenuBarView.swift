#if os(macOS)
import SwiftUI

/// The small panel that opens from the Mac menu bar icon.
struct MenuBarView: View {
    private let store = CaptureStore.shared

    var body: some View {
        VStack(alignment: .leading, spacing: Theme.Spacing.m) {
            CaptureField()

            HStack {
                Text("\(store.openCount) open")
                    .font(Theme.Fonts.caption)
                    .foregroundStyle(Theme.Colors.textSecondary)
                Spacer()
                Button("Quit") { NSApplication.shared.terminate(nil) }
                    .font(Theme.Fonts.caption)
            }
        }
        .padding(Theme.Spacing.m)
        .frame(width: Theme.Size.menuBarWidth)
        .background(Theme.Colors.background)
    }
}
#endif

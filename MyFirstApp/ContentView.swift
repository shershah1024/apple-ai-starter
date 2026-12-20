import SwiftUI

struct ContentView: View {
    private let store = CaptureStore.shared

    #if os(macOS)
    @AppStorage("showMenuBarExtra") private var showMenuBarExtra = true
    #endif

    var body: some View {
        NavigationStack {
            VStack(spacing: Theme.Spacing.s) {
                CaptureField()
                    .padding(.horizontal, Theme.Spacing.m)
                    .padding(.top, Theme.Spacing.m)

                if store.captures.isEmpty {
                    emptyState
                } else {
                    list
                }
            }
            .background(Theme.Colors.background)
            .navigationTitle("Quick Capture")
            #if os(macOS)
            .toolbar {
                Toggle("Show in Menu Bar", systemImage: "menubar.rectangle", isOn: $showMenuBarExtra)
                    .help("Show in Menu Bar")
            }
            #endif
        }
    }

    private var list: some View {
        List(store.captures) { capture in
            CaptureRow(capture: capture)
                .listRowSeparator(.hidden)
                .listRowBackground(Color.clear)
                .listRowInsets(EdgeInsets(
                    top: Theme.Spacing.xs, leading: Theme.Spacing.m,
                    bottom: Theme.Spacing.xs, trailing: Theme.Spacing.m
                ))
        }
        .listStyle(.plain)
        .scrollContentBackground(.hidden)
    }

    private var emptyState: some View {
        VStack(spacing: Theme.Spacing.s) {
            Text("Nothing captured yet")
                .font(Theme.Fonts.title)
                .foregroundStyle(Theme.Colors.textPrimary)
            Text("Type a thought above, or add one with Siri or Shortcuts.")
                .font(Theme.Fonts.body)
                .foregroundStyle(Theme.Colors.textSecondary)
                .multilineTextAlignment(.center)
        }
        .padding(Theme.Spacing.l)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

/// Text field with an add button. Used in the main window and the Mac menu bar.
struct CaptureField: View {
    @State private var text = ""
    @FocusState private var isFocused: Bool

    var body: some View {
        HStack(spacing: Theme.Spacing.s) {
            TextField("What's on your mind?", text: $text)
                .textFieldStyle(.plain)
                .font(Theme.Fonts.body)
                .foregroundStyle(Theme.Colors.textPrimary)
                .focused($isFocused)
                .onSubmit(add)

            Button("Add", systemImage: "plus.circle.fill", action: add)
                .labelStyle(.iconOnly)
                .buttonStyle(.plain)
                .font(Theme.Fonts.icon)
                .foregroundStyle(Theme.Colors.onAccent, Theme.Colors.accent)
        }
        .card()
    }

    private func add() {
        if CaptureStore.shared.add(text) { text = "" }
        isFocused = true
    }
}

struct CaptureRow: View {
    let capture: Capture

    var body: some View {
        Button {
            CaptureStore.shared.toggle(capture)
        } label: {
            HStack(spacing: Theme.Spacing.m) {
                Image(systemName: capture.isDone ? "checkmark.circle.fill" : "circle")
                    .font(Theme.Fonts.icon)
                    .foregroundStyle(capture.isDone ? Theme.Colors.accent : Theme.Colors.textSecondary)

                VStack(alignment: .leading, spacing: Theme.Spacing.xs) {
                    Text(capture.text)
                        .font(Theme.Fonts.body)
                        .foregroundStyle(capture.isDone ? Theme.Colors.textSecondary : Theme.Colors.textPrimary)
                        .strikethrough(capture.isDone)
                    Text(capture.createdAt, format: .dateTime.day().month().hour().minute())
                        .font(Theme.Fonts.caption)
                        .foregroundStyle(Theme.Colors.textSecondary)
                }
                Spacer(minLength: 0)
            }
            .card()
            .contentShape(.rect)
        }
        .buttonStyle(.plain)
        .accessibilityValue(capture.isDone ? "Done" : "Not done")
        .swipeActions { deleteButton }
        .contextMenu { deleteButton }
    }

    private var deleteButton: some View {
        Button("Delete", systemImage: "trash", role: .destructive) {
            CaptureStore.shared.delete(capture)
        }
    }
}

#Preview {
    ContentView()
}

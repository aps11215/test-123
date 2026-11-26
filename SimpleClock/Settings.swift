import SwiftUI

/// Keys for the user's preferences, saved on the device with @AppStorage.
enum SettingsKey {
    static let use24Hour = "use24Hour"
    static let showSeconds = "showSeconds"
    static let showAnalog = "showAnalog"
    static let keepAwake = "keepAwake"
}

struct SettingsView: View {
    @AppStorage(SettingsKey.use24Hour) private var use24Hour = false
    @AppStorage(SettingsKey.showSeconds) private var showSeconds = true
    @AppStorage(SettingsKey.showAnalog) private var showAnalog = true
    @AppStorage(SettingsKey.keepAwake) private var keepAwake = false

    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            Form {
                Section("Display") {
                    Toggle("24-hour time", isOn: $use24Hour)
                    Toggle("Show seconds", isOn: $showSeconds)
                    Toggle("Show analog clock", isOn: $showAnalog)
                }

                Section {
                    Toggle("Keep screen awake", isOn: $keepAwake)
                } footer: {
                    Text("Stops the screen from dimming while the clock is open, which is handy for a bedside or desk clock.")
                }
            }
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") { dismiss() }
                }
            }
        }
        .presentationDetents([.medium, .large])
    }
}

#Preview {
    SettingsView()
}

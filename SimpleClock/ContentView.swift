import SwiftUI
import UIKit

struct ContentView: View {
    @AppStorage(SettingsKey.use24Hour) private var use24Hour = false
    @AppStorage(SettingsKey.showSeconds) private var showSeconds = true
    @AppStorage(SettingsKey.showAnalog) private var showAnalog = true
    @AppStorage(SettingsKey.keepAwake) private var keepAwake = false

    @State private var showingSettings = false

    var body: some View {
        // Redraw on every whole second.
        TimelineView(.periodic(from: Self.startOfCurrentSecond(), by: 1)) { context in
            GeometryReader { geo in
                let isLandscape = geo.size.width > geo.size.height
                let layout = isLandscape
                    ? AnyLayout(HStackLayout(spacing: 48))
                    : AnyLayout(VStackLayout(spacing: 40))

                layout {
                    if showAnalog {
                        AnalogClockView(date: context.date)
                            .frame(maxWidth: 360, maxHeight: 360)
                    }
                    DigitalClockView(date: context.date, use24Hour: use24Hour, showSeconds: showSeconds)
                }
                .padding(24)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            }
        }
        .background(Color(.systemBackground))
        .overlay(alignment: .topTrailing) {
            Button {
                showingSettings = true
            } label: {
                Image(systemName: "gearshape")
                    .font(.title2)
                    .foregroundStyle(.secondary)
                    .padding()
            }
            .accessibilityLabel("Settings")
        }
        .sheet(isPresented: $showingSettings) {
            SettingsView()
        }
        .onAppear {
            UIApplication.shared.isIdleTimerDisabled = keepAwake
        }
        .onChange(of: keepAwake) { _, newValue in
            UIApplication.shared.isIdleTimerDisabled = newValue
        }
    }

    private static func startOfCurrentSecond() -> Date {
        Date(timeIntervalSinceReferenceDate: Date.timeIntervalSinceReferenceDate.rounded(.down))
    }
}

/// The time in large digits, with the date underneath.
struct DigitalClockView: View {
    let date: Date
    let use24Hour: Bool
    let showSeconds: Bool

    var body: some View {
        VStack(spacing: 8) {
            HStack(alignment: .firstTextBaseline, spacing: 6) {
                Text(timeText)
                    .font(.system(size: 72, weight: .light, design: .rounded))
                    .monospacedDigit()
                if !use24Hour {
                    Text(amPMText)
                        .font(.system(size: 24, weight: .medium, design: .rounded))
                        .foregroundStyle(.secondary)
                }
            }
            .lineLimit(1)
            .minimumScaleFactor(0.4)

            Text(date.formatted(.dateTime.weekday(.wide).month(.wide).day().year()))
                .font(.title3)
                .foregroundStyle(.secondary)
        }
        .accessibilityElement(children: .combine)
    }

    private var timeText: String {
        let hours = use24Hour ? "HH" : "h"
        let format = showSeconds ? "\(hours):mm:ss" : "\(hours):mm"
        return Self.string(from: date, format: format)
    }

    private var amPMText: String {
        Self.string(from: date, format: "a")
    }

    private static func string(from date: Date, format: String) -> String {
        let formatter = DateFormatter()
        formatter.locale = .current
        formatter.dateFormat = format
        return formatter.string(from: date)
    }
}

#Preview {
    ContentView()
}

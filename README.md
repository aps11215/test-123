# Simple Clock

A basic iPhone clock app built with SwiftUI.

- An analog clock face with hour, minute and second hands
- The time in large digits, with the date underneath
- Settings (the gear icon): 12- or 24-hour time, show or hide seconds, show or hide the analog face, and keep the screen awake
- Works in portrait and landscape, light and dark mode, on iPhone and iPad

## Run it

You need a Mac with **Xcode 16 or later**.

1. Clone this repo and double-click `SimpleClock.xcodeproj`.
2. At the top of Xcode, pick an iPhone simulator, such as "iPhone 16".
3. Press **⌘R**. The clock opens in the simulator.

### On your own iPhone

1. In Xcode, click the **SimpleClock** project, then the **SimpleClock** target, then **Signing & Capabilities**.
2. Under **Team**, choose your Apple ID. Choose "Add an Account…" if it isn't listed. A free Apple ID works.
3. If Xcode says the bundle identifier is taken, change `com.example.SimpleClock` to something unique, such as `com.yourname.SimpleClock`.
4. Plug in your iPhone, choose it as the run destination and press **⌘R**.
5. The first time:
   - Turn on **Settings → Privacy & Security → Developer Mode** on the phone.
   - Trust your developer certificate under **Settings → General → VPN & Device Management**.

Apps installed with a free Apple ID stop opening after 7 days. Run it from Xcode again to reinstall. A paid Apple Developer account removes that limit.

## Files

| File | What it does |
| --- | --- |
| `SimpleClock/SimpleClockApp.swift` | App entry point |
| `SimpleClock/ContentView.swift` | Main screen: layout, ticking timer, digital time and date |
| `SimpleClock/AnalogClockView.swift` | The analog clock face and hands |
| `SimpleClock/Settings.swift` | The settings sheet and saved preferences |
| `SimpleClock/Assets.xcassets` | App icon and accent colour |

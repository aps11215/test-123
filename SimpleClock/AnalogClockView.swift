import SwiftUI

/// A round clock face with hour, minute and second hands.
struct AnalogClockView: View {
    let date: Date

    var body: some View {
        GeometryReader { geo in
            let size = min(geo.size.width, geo.size.height)

            ZStack {
                ClockFace(size: size)

                ClockHand(angle: hourAngle, length: size * 0.25, width: size * 0.035, color: .primary)
                ClockHand(angle: minuteAngle, length: size * 0.37, width: size * 0.022, color: .primary)
                ClockHand(angle: secondAngle, length: size * 0.42, width: size * 0.008, color: .orange)

                Circle()
                    .fill(Color.orange)
                    .frame(width: size * 0.045, height: size * 0.045)
            }
            .frame(width: size, height: size)
            .position(x: geo.size.width / 2, y: geo.size.height / 2)
        }
        .aspectRatio(1, contentMode: .fit)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Analog clock")
        .accessibilityValue(date.formatted(date: .omitted, time: .shortened))
    }

    // MARK: - Hand angles (0° points at 12 o'clock)

    private var parts: (hour: Double, minute: Double, second: Double) {
        let c = Calendar.current.dateComponents([.hour, .minute, .second], from: date)
        let second = Double(c.second ?? 0)
        let minute = Double(c.minute ?? 0) + second / 60
        let hour = Double((c.hour ?? 0) % 12) + minute / 60
        return (hour, minute, second)
    }

    private var hourAngle: Angle { .degrees(parts.hour * 30) }
    private var minuteAngle: Angle { .degrees(parts.minute * 6) }
    private var secondAngle: Angle { .degrees(parts.second * 6) }
}

/// The dial: background, rim, minute ticks and hour numbers.
private struct ClockFace: View {
    let size: CGFloat

    var body: some View {
        let radius = size / 2

        ZStack {
            Circle()
                .fill(Color(.secondarySystemBackground))
            Circle()
                .stroke(Color.primary.opacity(0.85), lineWidth: max(2, size * 0.012))

            ForEach(0..<60, id: \.self) { tick in
                TickMark(isHour: tick % 5 == 0, size: size)
                    .rotationEffect(.degrees(Double(tick) * 6))
            }

            ForEach(1...12, id: \.self) { hour in
                let angle = Double(hour) * 30 * Double.pi / 180
                let distance = radius * 0.72
                Text("\(hour)")
                    .font(.system(size: size * 0.08, weight: .medium, design: .rounded))
                    .foregroundStyle(Color.primary)
                    .position(
                        x: radius + distance * CGFloat(sin(angle)),
                        y: radius - distance * CGFloat(cos(angle))
                    )
            }
        }
        .frame(width: size, height: size)
    }
}

/// One tick on the rim, drawn at 12 o'clock and then rotated into place.
private struct TickMark: View {
    let isHour: Bool
    let size: CGFloat

    var body: some View {
        let length = size * (isHour ? 0.06 : 0.03)
        let inset = size * 0.035
        Capsule()
            .fill(isHour ? Color.primary : Color.secondary)
            .frame(width: size * (isHour ? 0.012 : 0.005), height: length)
            .offset(y: -(size / 2 - inset - length / 2))
    }
}

/// A hand that starts at the centre and points along `angle`.
private struct ClockHand: View {
    let angle: Angle
    let length: CGFloat
    let width: CGFloat
    let color: Color

    var body: some View {
        Capsule()
            .fill(color)
            .frame(width: width, height: length)
            .offset(y: -length / 2)
            .rotationEffect(angle)
    }
}

#Preview {
    AnalogClockView(date: .now)
        .padding()
}

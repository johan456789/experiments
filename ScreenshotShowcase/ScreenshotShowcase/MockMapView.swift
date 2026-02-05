import SwiftUI

struct MockMapView: View {
    let pins: [MapPin]
    let routePoints: [CGPoint]
    let showLabels: Bool
    let cornerRadius: CGFloat

    var body: some View {
        GeometryReader { proxy in
            let size = proxy.size
            ZStack {
                LinearGradient(
                    colors: [Color(red: 0.16, green: 0.28, blue: 0.45), Color(red: 0.12, green: 0.22, blue: 0.36)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )

                MapGrid()
                    .opacity(0.45)

                RoadLayer()
                    .stroke(Color.white.opacity(0.2), lineWidth: 10)

                RoadLayer()
                    .stroke(Color.white.opacity(0.35), lineWidth: 3)

                RoutePath(routePoints: routePoints)
                    .stroke(Color.green.opacity(0.9), style: StrokeStyle(lineWidth: 4, lineCap: .round, lineJoin: .round))

                ForEach(pins) { pin in
                    MapPinView(pin: pin, showLabel: showLabels)
                        .position(x: size.width * pin.x, y: size.height * pin.y)
                }
            }
            .clipShape(RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .stroke(Color.white.opacity(cornerRadius > 0 ? 0.1 : 0.0), lineWidth: 1)
            )
        }
    }
}

private struct MapGrid: View {
    var body: some View {
        GeometryReader { proxy in
            let size = proxy.size
            Path { path in
                let spacing: CGFloat = 40
                var x: CGFloat = 0
                while x < size.width {
                    path.move(to: CGPoint(x: x, y: 0))
                    path.addLine(to: CGPoint(x: x, y: size.height))
                    x += spacing
                }
                var y: CGFloat = 0
                while y < size.height {
                    path.move(to: CGPoint(x: 0, y: y))
                    path.addLine(to: CGPoint(x: size.width, y: y))
                    y += spacing
                }
            }
            .stroke(Color.white.opacity(0.12), lineWidth: 1)
        }
    }
}

private struct RoadLayer: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.width * 0.1, y: rect.height * 0.2))
        path.addCurve(
            to: CGPoint(x: rect.width * 0.9, y: rect.height * 0.25),
            control1: CGPoint(x: rect.width * 0.35, y: rect.height * 0.05),
            control2: CGPoint(x: rect.width * 0.6, y: rect.height * 0.4)
        )
        path.move(to: CGPoint(x: rect.width * 0.2, y: rect.height * 0.1))
        path.addCurve(
            to: CGPoint(x: rect.width * 0.7, y: rect.height * 0.85),
            control1: CGPoint(x: rect.width * 0.25, y: rect.height * 0.45),
            control2: CGPoint(x: rect.width * 0.55, y: rect.height * 0.65)
        )
        path.move(to: CGPoint(x: rect.width * 0.05, y: rect.height * 0.65))
        path.addCurve(
            to: CGPoint(x: rect.width * 0.95, y: rect.height * 0.6),
            control1: CGPoint(x: rect.width * 0.25, y: rect.height * 0.55),
            control2: CGPoint(x: rect.width * 0.65, y: rect.height * 0.75)
        )
        return path
    }
}

private struct RoutePath: Shape {
    let routePoints: [CGPoint]

    func path(in rect: CGRect) -> Path {
        var path = Path()
        guard let first = routePoints.first else { return path }
        path.move(to: CGPoint(x: rect.width * first.x, y: rect.height * first.y))
        for point in routePoints.dropFirst() {
            path.addLine(to: CGPoint(x: rect.width * point.x, y: rect.height * point.y))
        }
        return path
    }
}

private struct MapPinView: View {
    let pin: MapPin
    let showLabel: Bool

    var body: some View {
        VStack(spacing: 6) {
            ZStack {
                Circle()
                    .fill(pin.color.opacity(0.9))
                    .frame(width: 18, height: 18)
                    .overlay(Circle().stroke(Color.white.opacity(0.8), lineWidth: 2))
                Circle()
                    .fill(Color.white)
                    .frame(width: 6, height: 6)
            }

            if showLabel {
                Text(pin.label)
                    .font(.caption2.weight(.semibold))
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(Color.black.opacity(0.6))
                    .foregroundColor(.white)
                    .clipShape(Capsule())
            }
        }
        .shadow(color: Color.black.opacity(0.35), radius: 6, x: 0, y: 4)
    }
}

import SwiftUI

struct ContentView: View {
    private let trip = TripData.sample
    @StateObject private var screenshotHandler = ScreenshotServiceHandler(trip: TripData.sample)

    var body: some View {
        GeometryReader { proxy in
            let insets = proxy.safeAreaInsets
            ZStack {
                Color.black.ignoresSafeArea()

                MockMapView(pins: trip.pins, routePoints: trip.routePoints, showLabels: true, cornerRadius: 0)
                    .ignoresSafeArea()

                VStack(spacing: 16) {
                    TopSearchBar()

                    HStack(spacing: 12) {
                        FloatingButton(systemName: "location.fill")
                        FloatingButton(systemName: "map")
                        FloatingButton(systemName: "slider.horizontal.3")
                    }
                    .frame(maxWidth: .infinity, alignment: .trailing)

                    Spacer()
                }
                .padding(.horizontal, 20)
                .padding(.top, insets.top + 12)

                VStack {
                    Spacer()
                    TripSheet(trip: trip)
                        .padding(.bottom, insets.bottom + 8)
                }
            }
            .ignoresSafeArea()
        }
        .overlay(
            ScreenshotServiceConfigurator(handler: screenshotHandler)
                .frame(width: 0, height: 0)
        )
    }
}

private struct TopSearchBar: View {
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: "magnifyingglass")
                .foregroundColor(.white.opacity(0.8))
            Text("Search places or friends")
                .foregroundColor(.white.opacity(0.7))
                .font(.subheadline)
                .frame(maxWidth: .infinity, alignment: .leading)
            Image(systemName: "mic.fill")
                .foregroundColor(.white.opacity(0.8))
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(Color.black.opacity(0.55))
        .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .stroke(Color.white.opacity(0.12), lineWidth: 1)
        )
    }
}

private struct FloatingButton: View {
    let systemName: String

    var body: some View {
        Image(systemName: systemName)
            .font(.system(size: 16, weight: .semibold))
            .frame(width: 40, height: 40)
            .background(Color.black.opacity(0.6))
            .foregroundColor(.white)
            .clipShape(Circle())
            .overlay(Circle().stroke(Color.white.opacity(0.12), lineWidth: 1))
            .shadow(color: Color.black.opacity(0.3), radius: 6, x: 0, y: 4)
    }
}

private struct TripSheet: View {
    let trip: TripData

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Capsule()
                .fill(Color.white.opacity(0.2))
                .frame(width: 50, height: 6)
                .frame(maxWidth: .infinity)

            Text(trip.title)
                .font(.title2.weight(.bold))
                .foregroundColor(.white)

            Text(trip.subtitle)
                .font(.subheadline)
                .foregroundColor(.white.opacity(0.7))

            HStack(spacing: 16) {
                Label(trip.distance, systemImage: "figure.walk")
                Label(trip.duration, systemImage: "clock")
            }
            .font(.subheadline.weight(.semibold))
            .foregroundColor(.white)

            Divider()
                .background(Color.white.opacity(0.1))

            ForEach(trip.stops) { stop in
                HStack(spacing: 12) {
                    Circle()
                        .fill(stop.color)
                        .frame(width: 10, height: 10)
                    VStack(alignment: .leading, spacing: 4) {
                        Text(stop.title)
                            .foregroundColor(.white)
                            .font(.subheadline.weight(.semibold))
                        Text(stop.subtitle)
                            .foregroundColor(.white.opacity(0.7))
                            .font(.caption)
                    }
                    Spacer()
                    Text(stop.time)
                        .foregroundColor(.white.opacity(0.8))
                        .font(.caption.weight(.semibold))
                }
            }

            Button(action: {}) {
                HStack {
                    Image(systemName: "square.and.arrow.up")
                    Text("Share route")
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 12)
                .background(Color.white.opacity(0.15))
                .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
            }
            .foregroundColor(.white)
        }
        .padding(20)
        .background(
            RoundedRectangle(cornerRadius: 26, style: .continuous)
                .fill(Color.black.opacity(0.7))
                .overlay(
                    RoundedRectangle(cornerRadius: 26, style: .continuous)
                        .stroke(Color.white.opacity(0.12), lineWidth: 1)
                )
        )
        .padding(.horizontal, 16)
        .padding(.bottom, 12)
    }
}

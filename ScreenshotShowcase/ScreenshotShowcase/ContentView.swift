import SwiftUI

struct ContentView: View {
    private let trip = TripData.sample
    @StateObject private var screenshotHandler = ScreenshotServiceHandler(trip: TripData.sample)

    var body: some View {
        MockMapView(pins: trip.pins, routePoints: trip.routePoints, showLabels: true, cornerRadius: 0)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .ignoresSafeArea()
            .overlay(alignment: .bottom) {
                BottomSheet(trip: trip)
                    .padding(.horizontal, 16)
                    .padding(.bottom, 12)
            }
            .overlay(
                ScreenshotServiceConfigurator(handler: screenshotHandler)
                    .frame(width: 0, height: 0)
            )
            .background(Color(red: 0.13, green: 0.22, blue: 0.35).ignoresSafeArea())
    }
}

private struct BottomSheet: View {
    let trip: TripData

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            Capsule()
                .fill(Color.white.opacity(0.24))
                .frame(width: 50, height: 6)
                .frame(maxWidth: .infinity)

            Text(trip.title)
                .font(.title2.weight(.bold))
                .foregroundColor(.white)

            Text(trip.subtitle)
                .font(.subheadline)
                .foregroundColor(.white.opacity(0.78))

            HStack(spacing: 16) {
                Label(trip.distance, systemImage: "figure.walk")
                Label(trip.duration, systemImage: "clock")
            }
            .font(.headline)
            .foregroundColor(.white)

            Button(action: {}) {
                HStack(spacing: 8) {
                    Image(systemName: "square.and.arrow.up")
                    Text("Share route")
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 12)
                .background(Color.white.opacity(0.16))
                .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
            }
            .foregroundColor(.white)
        }
        .padding(20)
        .frame(maxWidth: .infinity)
        .frame(height: 240)
        .background(
            RoundedRectangle(cornerRadius: 26, style: .continuous)
                .fill(Color.black.opacity(0.72))
                .overlay(
                    RoundedRectangle(cornerRadius: 26, style: .continuous)
                        .stroke(Color.white.opacity(0.12), lineWidth: 1)
                )
        )
    }
}

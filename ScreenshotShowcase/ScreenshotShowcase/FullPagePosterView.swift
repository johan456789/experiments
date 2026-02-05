import SwiftUI

struct FullPagePosterView: View {
    let trip: TripData
    let size: CGSize

    var body: some View {
        VStack(spacing: 24) {
            header
            MockMapView(pins: trip.pins, routePoints: trip.routePoints, showLabels: false, cornerRadius: 24)
                .frame(height: size.height * 0.45)

            itinerary
            notes
            footer
        }
        .padding(.horizontal, 24)
        .padding(.top, 32)
        .padding(.bottom, 40)
        .frame(width: size.width, height: size.height, alignment: .top)
        .background(
            LinearGradient(
                colors: [Color.white, Color(red: 0.94, green: 0.95, blue: 0.97)],
                startPoint: .top,
                endPoint: .bottom
            )
        )
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Shareable Route")
                .font(.caption.weight(.semibold))
                .foregroundColor(.secondary)
                .textCase(.uppercase)
            Text(trip.title)
                .font(.title.weight(.bold))
            Text(trip.subtitle)
                .font(.subheadline)
                .foregroundColor(.secondary)
            HStack(spacing: 16) {
                Label(trip.distance, systemImage: "figure.walk")
                Label(trip.duration, systemImage: "clock")
            }
            .font(.subheadline.weight(.semibold))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private var itinerary: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Itinerary")
                .font(.headline)
            ForEach(trip.stops) { stop in
                HStack(spacing: 12) {
                    Circle()
                        .fill(stop.color)
                        .frame(width: 10, height: 10)
                    VStack(alignment: .leading, spacing: 4) {
                        Text(stop.title)
                            .font(.subheadline.weight(.semibold))
                        Text(stop.subtitle)
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    Spacer()
                    Text(stop.time)
                        .font(.caption.weight(.semibold))
                        .foregroundColor(.secondary)
                }
            }
        }
        .padding(16)
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .stroke(Color.black.opacity(0.08), lineWidth: 1)
        )
        .shadow(color: Color.black.opacity(0.06), radius: 12, x: 0, y: 8)
    }

    private var notes: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Notes")
                .font(.headline)
            ForEach(trip.notes, id: \.self) { note in
                HStack(alignment: .top, spacing: 10) {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundColor(.green)
                    Text(note)
                        .font(.subheadline)
                }
            }
        }
        .padding(16)
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .stroke(Color.black.opacity(0.08), lineWidth: 1)
        )
    }

    private var footer: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text("Share without the UI chrome")
                    .font(.footnote.weight(.semibold))
                Text("Generated via UIScreenshotServiceDelegate")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            Spacer()
            Image(systemName: "qrcode")
                .font(.title3)
                .padding(12)
                .background(Color.black.opacity(0.05))
                .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
        }
        .padding(16)
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .stroke(Color.black.opacity(0.08), lineWidth: 1)
        )
    }
}

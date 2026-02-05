import SwiftUI

struct TripStop: Identifiable {
    let id = UUID()
    let title: String
    let subtitle: String
    let time: String
    let color: Color
}

struct MapPin: Identifiable {
    let id = UUID()
    let x: CGFloat
    let y: CGFloat
    let label: String
    let color: Color
}

struct TripData {
    let title: String
    let subtitle: String
    let distance: String
    let duration: String
    let notes: [String]
    let stops: [TripStop]
    let pins: [MapPin]
    let routePoints: [CGPoint]

    static let sample = TripData(
        title: "Sunset Food Crawl",
        subtitle: "Mission District, San Francisco",
        distance: "3.1 mi",
        duration: "2 hr 10 min",
        notes: [
            "Start at Dolores Park for golden hour.",
            "Bring a jacket for the windy ridge.",
            "Final stop has live music after 8 PM."
        ],
        stops: [
            TripStop(title: "Dolores Park", subtitle: "Meet-up point", time: "5:40 PM", color: .green),
            TripStop(title: "El Buen Comer", subtitle: "Tacos + aguas frescas", time: "6:10 PM", color: .orange),
            TripStop(title: "Mission Cliffs", subtitle: "Quick bouldering", time: "6:45 PM", color: .blue),
            TripStop(title: "Fireside Lounge", subtitle: "Cocktails + patio", time: "7:30 PM", color: .pink)
        ],
        pins: [
            MapPin(x: 0.18, y: 0.22, label: "Start", color: .green),
            MapPin(x: 0.42, y: 0.38, label: "Tacos", color: .orange),
            MapPin(x: 0.63, y: 0.52, label: "Cliffs", color: .blue),
            MapPin(x: 0.78, y: 0.72, label: "Lounge", color: .pink)
        ],
        routePoints: [
            CGPoint(x: 0.12, y: 0.18),
            CGPoint(x: 0.26, y: 0.28),
            CGPoint(x: 0.42, y: 0.38),
            CGPoint(x: 0.55, y: 0.45),
            CGPoint(x: 0.63, y: 0.52),
            CGPoint(x: 0.72, y: 0.64),
            CGPoint(x: 0.82, y: 0.74)
        ]
    )
}

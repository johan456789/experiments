import SwiftUI
import UIKit

@MainActor
final class ScreenshotServiceHandler: NSObject, ObservableObject, UIScreenshotServiceDelegate {
    private var trip: TripData

    init(trip: TripData) {
        self.trip = trip
        super.init()
    }

    func updateTrip(_ trip: TripData) {
        self.trip = trip
    }

    func screenshotService(
        _ screenshotService: UIScreenshotService,
        generatePDFRepresentationWithCompletion completionHandler: @escaping (Data?, Int, CGRect) -> Void
    ) {
        let screenBounds = UIScreen.main.bounds
        let targetWidth = screenBounds.width
        let targetHeight = max(screenBounds.height * 1.6, screenBounds.width * 2.1)
        let targetSize = CGSize(width: targetWidth, height: targetHeight)

        let renderer = ScreenshotPDFRenderer(trip: trip, size: targetSize)
        let data = renderer.render()

        let visibleRect = CGRect(origin: .zero, size: screenBounds.size)

        completionHandler(data, 0, visibleRect)
    }
}

private struct ScreenshotPDFRenderer {
    let trip: TripData
    let size: CGSize

    @MainActor
    func render() -> Data? {
        if #available(iOS 16.0, *) {
            let view = FullPagePosterView(trip: trip, size: size)
                .frame(width: size.width, height: size.height)
            let renderer = ImageRenderer(content: view)
            renderer.scale = UIScreen.main.scale
            guard let image = renderer.uiImage else { return nil }
            return pdfData(from: image)
        } else {
            return legacyPDFRender()
        }
    }

    @MainActor
    private func pdfData(from image: UIImage) -> Data? {
        let format = UIGraphicsPDFRendererFormat()
        let renderer = UIGraphicsPDFRenderer(bounds: CGRect(origin: .zero, size: size), format: format)
        return renderer.pdfData { context in
            context.beginPage()
            image.draw(in: CGRect(origin: .zero, size: size))
        }
    }

    @MainActor
    private func legacyPDFRender() -> Data? {
        let hostingController = UIHostingController(rootView: FullPagePosterView(trip: trip, size: size))
        hostingController.view.bounds = CGRect(origin: .zero, size: size)
        hostingController.view.backgroundColor = UIColor.systemBackground
        hostingController.view.layoutIfNeeded()

        let format = UIGraphicsPDFRendererFormat()
        let renderer = UIGraphicsPDFRenderer(bounds: CGRect(origin: .zero, size: size), format: format)
        return renderer.pdfData { context in
            context.beginPage()
            hostingController.view.drawHierarchy(in: CGRect(origin: .zero, size: size), afterScreenUpdates: true)
        }
    }
}

struct ScreenshotServiceConfigurator: UIViewControllerRepresentable {
    let handler: ScreenshotServiceHandler

    func makeUIViewController(context: Context) -> ScreenshotHookViewController {
        ScreenshotHookViewController(handler: handler)
    }

    func updateUIViewController(_ uiViewController: ScreenshotHookViewController, context: Context) {
        uiViewController.handler = handler
    }
}

final class ScreenshotHookViewController: UIViewController {
    var handler: ScreenshotServiceHandler

    init(handler: ScreenshotServiceHandler) {
        self.handler = handler
        super.init(nibName: nil, bundle: nil)
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        if #available(iOS 13.0, *) {
            view.window?.windowScene?.screenshotService?.delegate = handler
        }
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        if #available(iOS 13.0, *) {
            view.window?.windowScene?.screenshotService?.delegate = nil
        }
    }
}

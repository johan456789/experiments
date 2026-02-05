# Screenshot Showcase (MVP)

A tiny SwiftUI app that demonstrates `UIScreenshotServiceDelegate` by returning a
clean, shareable PDF when the user selects Full Page in the screenshot UI. The
Screen capture includes UI chrome (search bar, floating controls, bottom sheet),
while Full Page returns a polished route poster without any chrome, similar to
the [Apple Maps example](https://x.com/zats/status/2018307140667212144).

## How It Works

- Screen tab: the system captures exactly what’s visible, including UI overlays.
- Full Page tab: the app’s `UIScreenshotServiceDelegate` provides a PDF that
  swaps in a shareable route poster layout.

| Screen                                  | Full Page                                      |
| --------------------------------------- | ---------------------------------------------- |
| ![Screen](assets/screen-sceenshot.png)  | ![Full Page](assets/full-page-screenshot.png)  |

## Run It

1. Open `ScreenshotShowcase/ScreenshotShowcase.xcodeproj` in Xcode 15+.
2. Select an iOS 17+ simulator (or a device).
3. Press Run.
4. Take a screenshot (Cmd+S in the simulator).
5. Tap the screenshot preview and switch between Screen and Full Page.

If the Full Page tab doesn’t appear, make sure you’re running on iOS 13+ and
that the app is in the foreground when the screenshot is taken.

## Where To Look

- `ScreenshotShowcase/ScreenshotShowcase/ScreenshotService.swift` sets
  `UIScreenshotServiceDelegate` and generates the full-page PDF.
- `ScreenshotShowcase/ScreenshotShowcase/ContentView.swift` contains the
  on-screen UI with chrome.
- `ScreenshotShowcase/ScreenshotShowcase/FullPagePosterView.swift` is the clean,
  shareable layout used for Full Page screenshots.

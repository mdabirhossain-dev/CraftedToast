# CraftedToast

A native SwiftUI toast presenter for iPhone, iPad, Mac and Apple Vision Pro. Choose a layout, give it a semantic type, and update or dismiss it using its ID.

![Simulator recording of a message entering from the side, an upload advancing to completion and a Link copied capsule stacking above it](Documentation/Images/stack.gif)

[Install](#installation) · [First toast](#first-toast) · [Choose a style](#style-gallery) · [Customize](#customize-a-toast) · [Gestures](#motion-gestures-and-time) · [Queue](#queue-and-windows) · [Accessibility](#accessibility-and-localization)

## Installation

CraftedToast supports **iOS and iPadOS 18.6+, macOS 15.6+ and visionOS 26.5+**. Use Xcode with Swift tools 6.4 or later. The package has no third-party dependencies.

Copy this Swift Package Manager URL.

```text
https://github.com/mdabirhossain-dev/CraftedToast.git
```

1. In Xcode, choose **File → Add Package Dependencies**. Paste the URL above and choose **Up to Next Major Version** starting at **1.0.0**.
2. Link the **CraftedToast** product to the application target.
3. Import `CraftedToast` and attach `.toastContainer()` once to a full-window root.

In a Swift package manifest, add `.package(url: "https://github.com/mdabirhossain-dev/CraftedToast.git", from: "1.0.0")` to dependencies and `.product(name: "CraftedToast", package: "CraftedToast")` to your target. SwiftPM downloads the compiled framework and validates its checksum.

[Release notes](CHANGELOG.md) · [Download 1.0.1](https://github.com/mdabirhossain-dev/CraftedToast/releases/tag/1.0.1) · [License](https://github.com/mdabirhossain-dev/CraftedToast/blob/main/LICENSE)

## First toast

```swift
import SwiftUI
import CraftedToast

struct ContentView: View {
    var body: some View {
        Button("Save") {
            toastCenter.show(ToastItem(type: .success, title: "Saved", style: .microCapsule))
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .toastContainer()
    }
}
```

Attach the container once to a view filling the scene. From any main-actor call site, use `toastCenter.show(...)`. No environment object is required. Call `await MainActor.run { toastCenter.show(ToastItem(title: "Done")) }` from asynchronous work outside the main actor. Build requests containing UI closures on that actor.

## Style gallery

Each preview is a cropped recording of the native SwiftUI demo on an iPhone 17 simulator. Loops shorten the waiting time. The examples assume the imports and container above. They run on the main actor. Try one block at a time.

Prefer a static guide? [Read all 25 examples without animation](Documentation/Recipes.md).

| What do you want to show? | Choose a layout |
|---|---|
| Quick feedback | [Micro capsule](#micro-capsule) · [Text only](#text-only) · [Status dot](#status-dot) · [Compact two-line](#compact-two-line) · [Icon bubble](#icon-bubble) |
| Messages and status | [Messenger](#messenger) · [Status strip](#status-strip) · [Edge banner](#edge-banner) · [Solid confirmation](#solid-confirmation) · [Outline](#outline) · [Floating glass](#floating-glass) |
| Work in progress | [Linear progress](#linear-progress) · [Circular progress](#circular-progress) · [Indeterminate loading](#indeterminate-loading) · [Download manager](#download-manager) · [Connectivity](#connectivity) · [Countdown](#countdown) |
| Decisions and details | [Snackbar](#snackbar) · [Rich information](#rich-information) · [Action prompt](#action-prompt) · [Activity summary](#activity-summary) · [Media thumbnail](#media-thumbnail) · [Expandable](#expandable) · [Achievement](#achievement) · [Checklist summary](#checklist-summary) |

## Quick feedback

### Micro capsule

![Link copied with a green checkmark](Documentation/Images/Styles/microCapsule.gif)

**`.microCapsule`**

Acknowledge a single tap, such as copying a link. Keep the title short. The capsule hugs the icon and title and omits the message.

```swift
let item = ToastItem(
    type: .success, title: "Link copied",
    duration: 5,
    style: .microCapsule)
toastCenter.show(item)
```

### Text only

![Saved to drafts appears as floating text](Documentation/Images/Styles/textOnly.gif)

**`.textOnly`**

Use a short phrase when a symbol would add little. For bare text over a predictable surface, set `item.appearance.background = .clear`, `borderWidth = 0` and `shadowRadius = 0` on that appearance.

```swift
let item = ToastItem(
    type: .neutral, title: "Saved to drafts",
    duration: 5,
    style: .textOnly)
toastCenter.show(item)
```

### Status dot

![Green dot beside All systems online](Documentation/Images/Styles/statusDot.gif)

**`.statusDot`**

Report a lightweight state change. Spell out the state in the title so the dot’s color is optional information.

```swift
let item = ToastItem(
    type: .online, title: "All systems online",
    duration: 5,
    style: .statusDot)
toastCenter.show(item)
```

### Compact two-line

![Changes saved with a sync confirmation below it](Documentation/Images/Styles/compactTwoLine.gif)

**`.compactTwoLine`**

Pair a result with one supporting detail. This is the default layout. Set `item.appearance.iconPlacement` to move the symbol.

```swift
let item = ToastItem(
    type: .success, title: "Changes saved",
    message: "Synced across your devices", duration: 5,
    style: .compactTwoLine)
toastCenter.show(item)
```

### Icon bubble

![Bookmark symbol above In your library](Documentation/Images/Styles/iconBubble.gif)

**`.iconBubble`**

Highlight a familiar symbol with the title underneath. Replace the bookmark with a custom `Image` or an SF Symbol and keep the caption brief.

```swift
var item = ToastItem(
    type: .custom(.init(label: "Library", systemImage: "bookmark.fill", tint: .indigo)), title: "In your library",
    duration: 5,
    style: .iconBubble)
item.icon = Image(systemName: "bookmark.fill")
toastCenter.show(item)
```

[Back to the style gallery](#style-gallery)

## Messages and status

### Messenger

![Mina Chen’s avatar, message preview and time slide in from the side](Documentation/Images/Styles/messenger.gif)

**`.messenger`**

Use the title for the sender, the message for a preview and `metadata` for a localized timestamp. The first image in `avatars` replaces the person symbol. Omit sensitive message text when the screen may be shared.

```swift
var item = ToastItem(
    type: .info, title: "Mina Chen",
    message: "Meet by the lake at six?", duration: 5,
    style: .messenger, motion: .init(entry: .leading, exit: .trailing))
item.metadata = "5:42 PM"
toastCenter.show(item)
```

### Status strip

![Online, Studio Wi-Fi and 5 GHz on one line](Documentation/Images/Styles/statusStrip.gif)

**`.statusStrip`**

Display three short pieces of information in a quiet row. The semantic type supplies the category. Use `metadata` for an extra value such as a frequency.

```swift
var item = ToastItem(
    type: .online, title: "Studio Wi-Fi",
    duration: 5,
    style: .statusStrip)
item.metadata = "5 GHz"
toastCenter.show(item)
```

### Edge banner

![Low storage warning with an amber rail and remaining space](Documentation/Images/Styles/edgeBanner.gif)

**`.edgeBanner`**

Call attention to a recoverable issue. Put the issue in the title and a concrete detail in the message. Use an alert if continuing requires a decision.

```swift
let item = ToastItem(
    type: .warning, title: "Low storage",
    message: "Only 420 MB remaining", duration: 5,
    style: .edgeBanner)
toastCenter.show(item)
```

### Solid confirmation

![Green result card confirming a booked trip](Documentation/Images/Styles/solidConfirmation.gif)

**`.solidConfirmation`**

Confirm an important completed action. The semantic accent colors the background. Include a reference or route in the message to identify the result.

```swift
let item = ToastItem(
    type: .success, title: "Trip booked",
    message: "Dhaka → Tokyo", duration: 5,
    style: .solidConfirmation)
toastCenter.show(item)
```

### Outline

![Version update with an Information chip](Documentation/Images/Styles/outline.gif)

**`.outline`**

Pair a title with a compact category chip. Set `item.category` to a localized alternative and `item.appearance.borderColor` to adjust the outline.

```swift
let item = ToastItem(
    type: .info, title: "Version 2.1 available",
    duration: 5,
    style: .outline)
toastCenter.show(item)
```

### Floating glass

![Focus mode with a moon and end time on a translucent surface](Documentation/Images/Styles/floatingGlass.gif)

**`.floatingGlass`**

Show a temporary mode or setting. A primary action replaces the inline message. Glass uses the available system surface and adapts to Reduce Transparency.

```swift
var item = ToastItem(
    type: .custom(.init(label: "Focus", systemImage: "moon.fill", tint: .indigo)), title: "Focus",
    message: "Until 6 PM", duration: 5,
    style: .floatingGlass)
item.icon = Image(systemName: "moon.fill")
toastCenter.show(item)
```

[Back to the style gallery](#style-gallery)

## Work in progress

### Linear progress

![Upload percentage and file count increase above a horizontal bar](Documentation/Images/Styles/linearProgress.gif)

**`.linearProgress`**

Use for a known total. The value is a fraction from zero to one. Update both the fraction and the description from the same progress event. Dismiss the persistent request when finished.

```swift
let item = ToastItem(
    type: .progress, title: "Uploading photos",
    message: "0 of 50 files", duration: nil,
    style: .linearProgress, progress: 0)
let id = toastCenter.show(item)

// In the upload progress callback
toastCenter.update(id: id, message: "32 of 50 files", progress: 0.64)
```

### Circular progress

![A progress ring fills next to a film rendering estimate](Documentation/Images/Styles/circularProgress.gif)

**`.circularProgress`**

Use a ring when the task description needs room. Update the existing ID as the task advances. Omitting the initial fraction shows a spinner until the first update.

```swift
let item = ToastItem(
    type: .progress, title: "Rendering film",
    message: "About 2 min left", duration: nil,
    style: .circularProgress, progress: 0)
let id = toastCenter.show(item)

// When the renderer reports 64%
toastCenter.update(id: id, progress: 0.64)
```

### Indeterminate loading

![A spinner runs while the app searches for devices](Documentation/Images/Styles/indeterminateLoading.gif)

**`.indeterminateLoading`**

Use while the amount of work is unknown. Keep the request visible until the operation ends. Call `dismiss` on cancellation and change its style when a result arrives.

```swift
let item = ToastItem(
    type: .loading, title: "Looking for devices…",
    duration: nil,
    style: .indeterminateLoading)
let id = toastCenter.show(item)

// When discovery finishes
toastCenter.dismiss(id)
```

### Download manager

![Download percentage and megabytes advance beside Cancel](Documentation/Images/Styles/downloadManager.gif)

**`.downloadManager`**

Identify the file, report transferred bytes and provide a cancellation handler. Wire Cancel to the underlying transfer. Closing the notification alone leaves your operation running.

```swift
var item = ToastItem(
    type: .progress, title: "Coast.zip",
    message: "0 of 25 MB", duration: nil,
    style: .downloadManager, progress: 0)
item.primary = ToastAction("Cancel") { _ in
    toastCenter.show(.init(type: .success, title: "Cancelled", style: .microCapsule))
}
let id = toastCenter.show(item)

// When 16 MB have arrived
toastCenter.update(id: id, message: "16 of 25 MB", progress: 0.64)
```

### Connectivity

![Offline changes to reconnecting and then online](Documentation/Images/Styles/connectivity.gif)

**`.connectivity`**

Represent a connection lifecycle with one ID. Send these updates from the corresponding network callbacks. The loading state replaces the symbol with a spinner.

```swift
let item = ToastItem(
    type: .offline, title: "Waiting for Wi-Fi",
    duration: nil,
    style: .connectivity)
let id = toastCenter.show(item)

// At the start of a retry
toastCenter.update(id: id, type: .loading, title: "Reconnecting…")
// When the network is reachable again
toastCenter.update(id: id, type: .online, title: "Back online")
```

### Countdown

![A timer counts down beside Sending email and Cancel](Documentation/Images/Styles/countdown.gif)

**`.countdown`**

Display the remaining notification lifetime. Holding a toast pauses its timer. Schedule the email separately in your app and connect Cancel to that work.

```swift
var item = ToastItem(
    type: .neutral, title: "Sending email",
    duration: 5,
    style: .countdown)
item.primary = ToastAction("Cancel") { _ in
    toastCenter.show(.init(type: .success, title: "Cancelled", style: .microCapsule))
}
toastCenter.show(item)
```

[Back to the style gallery](#style-gallery)

## Decisions and details

### Snackbar

![Photo archived with an Undo button](Documentation/Images/Styles/snackbar.gif)

**`.snackbar`**

Offer one quick action after a reversible operation. Put the actual restore call in the handler. The sample shows the feedback that follows a successful restore.

```swift
var item = ToastItem(
    type: .neutral, title: "Photo archived",
    duration: 5,
    style: .snackbar)
item.primary = ToastAction("Undo") { _ in
    toastCenter.show(.init(type: .success, title: "Photo restored", style: .microCapsule))
}
toastCenter.show(item)
```

### Rich information

![Design review schedule with a meeting room and duration](Documentation/Images/Styles/richInformation.gif)

**`.richInformation`**

Give a longer update with a distinct footer. Use `details` for optional supporting rows and `metadata` for a location, date or duration.

```swift
var item = ToastItem(
    type: .info, title: "Design review",
    message: "The team moved your meeting to Friday at 10 AM.", duration: 5,
    style: .richInformation)
item.metadata = "Studio B · 45 min"
toastCenter.show(item)
```

### Action prompt

![Upload interrupted with Retry and Later buttons](Documentation/Images/Styles/actionPrompt.gif)

**`.actionPrompt`**

Offer two optional choices. The primary handler can await a retry. Buttons remain disabled while a handler runs. Use an alert for a decision that must block the app.

```swift
var item = ToastItem(
    type: .error, title: "Upload interrupted",
    message: "Try your connection again.", duration: 5,
    style: .actionPrompt)
item.primary = ToastAction("Retry") { _ in
    toastCenter.show(.init(type: .success, title: "Upload resumed", style: .microCapsule))
}
item.secondary = ToastAction("Later", appearance: .bordered) { _ in }
toastCenter.show(item)
```

### Activity summary

![Two avatars and a count above two workspace events](Documentation/Images/Styles/activitySummary.gif)

**`.activitySummary`**

Group related events in one card. The count comes from `details`. Supply up to three avatar images to identify the participants.

```swift
var item = ToastItem(
    type: .info, title: "In your workspace",
    duration: 5,
    style: .activitySummary)
item.details = ["Mina shared a draft", "Leo added a comment"]
item.avatars = ["person.crop.circle.fill", "person.crop.circle.badge.checkmark"].map { Image(systemName: $0) }
toastCenter.show(item)
```

### Media thumbnail

![Waveform artwork beside a track title, album and duration](Documentation/Images/Styles/mediaThumbnail.gif)

**`.mediaThumbnail`**

Use for media or file previews. Supply artwork through `thumbnail`. Set `thumbnailSize` and `thumbnailRadius` on the appearance to control the crop.

```swift
var item = ToastItem(
    type: .custom(.init(label: "Playing", systemImage: "music.note", tint: .indigo)), title: "Northern Lights",
    message: "Alpine Sessions", duration: 5,
    style: .mediaThumbnail)
item.icon = Image(systemName: "music.note")
item.metadata = "03:42"
item.thumbnail = Image(systemName: "waveform.circle.fill")
toastCenter.show(item)
```

### Expandable

![Collapsed Release notes card with a disclosure chevron](Documentation/Images/Styles/expandable.gif)

**`.expandable`**

Let people choose whether to read the details. Tap the chevron to reveal the message, optional detail rows and primary action. Use a persistent duration for longer reading.

```swift
let item = ToastItem(
    type: .info, title: "Release notes",
    message: "This update adds offline editing and shared collections.", duration: nil,
    style: .expandable)
toastCenter.show(item)
```

### Achievement

![An orange trophy and laurels celebrate a seven-day streak](Documentation/Images/Styles/achievement.gif)

**`.achievement`**

Celebrate a milestone with a symbol, title and supporting line. The bouncy preset respects Reduce Motion. Set `item.icon` to substitute another award.

```swift
var item = ToastItem(
    type: .success, title: "Seven days in a row!",
    message: "Your longest streak yet", duration: 5,
    style: .achievement, motion: .init(preset: .bouncy))
item.appearance.accent = .orange
toastCenter.show(item)
```

### Checklist summary

![Two completed tasks and one pending task with a two of three count](Documentation/Images/Styles/checklistSummary.gif)

**`.checklistSummary`**

Summarize multiple results. Each `ToastCheck` supplies a label and completion flag. The count is calculated from the array. These rows report state and do not toggle it.

```swift
var item = ToastItem(
    type: .success, title: "Trip checklist",
    duration: 5,
    style: .checklistSummary)
item.checks = [
    .init("Train tickets", completed: true),
    .init("Hotel", completed: true),
    .init("Pack", completed: false)
]
toastCenter.show(item)
```

[Back to the style gallery](#style-gallery)

## Customize a toast

```swift
toastCenter.configuration.appearance.radius = 16
toastCenter.configuration.styles[.messenger, default: .init()].radius = 22

var chat = ToastItem(
    type: .info, title: "Mina Chen", message: "Meet by the lake at six?",
    duration: 8, style: .messenger,
    motion: .init(entry: .leading, exit: .trailing, preset: .snappy)
)
chat.avatars = [Image(systemName: "person.crop.circle.fill")]
chat.metadata = "5:42 PM"
chat.appearance.accent = .indigo
chat.appearance.titleFont = .headline.bold()
chat.appearance.closePosition = .topTrailing
toastCenter.show(chat)
```

Each non-nil item property wins over the style setting, then the global setting, then the built-in default. Reuse a `ToastAppearance` value for a custom theme. Choose system, light or dark mode, material, glass or a color. Set foreground and element colors, fonts, alignment, line limits, symbol position, size, padding, spacing, corners, outline, shadow, opacity and min/max width. Avatar, thumbnail, progress and action controls have dedicated overrides.

Types include success, error, warning, info, neutral, loading, progress, offline, online and custom. Override `item.icon` with an `Image`, `item.category` with a localized label, or supply a custom type.

```swift
let download = ToastCustomType(label: "Download", systemImage: "arrow.down.circle.fill", tint: .purple)
toastCenter.show(ToastItem(type: .custom(download), title: "Ready", style: .richInformation))
```

## Motion, gestures and time

The default is a 300 ms slide and fade on both entry and exit. Each edge can independently be top, bottom, leading or trailing. Placement is separate. Presets also include slide, fade, scale, scale with fade, spring, snappy, bouncy, smooth, none and a custom animation closure. Use a finite animation for custom timing.

- Timed requests start after entrance. The default is four seconds. Finite durations are clamped to 0.1 through 86,400 seconds. Nonfinite values use four seconds. Pass `duration: nil` to persist.
- Hold a card to pause its timer. Drag toward its configured **exit** edge to move it, then release at 64 points or more to dismiss. For example, a toast with `exit: .top` moves only upward. Leading and trailing follow the reading direction.
- Sideways and opposite drags leave the card in place. A mostly exit-directed diagonal moves only along the exit axis. A qualifying reverse swipe keeps the card stationary and resets its timer to half the original duration every time. An eight-second toast gets four seconds, even after repeated reverse swipes. Persistent toasts stay persistent. Short, sideways and cancelled drags resume the remaining time.
- Use `ToastGesture` to change the threshold, enable velocity detection or disable dragging. A qualifying fling requires at least a quarter of the threshold. The legacy `lockToExitAxis` setting no longer permits free movement.
- Automatic close controls appear on persistent and detailed cards. Use `.always` or `.hidden` and choose a leading or trailing slot aligned at the top, middle or bottom. For persistent cards with hidden controls, provide another visible way to dismiss.

## Queue and windows

```swift
var policy = ToastConfiguration()
policy.position = .bottomTrailing
policy.visibleLimit = 2
policy.queueLimit = 12
policy.overflow = .queue
policy.order = .newestFirst
policy.duplicates = .ignoreMatchingKey
toastCenter.configuration = policy
```

Each center starts with three visible slots and 32 waiting slots. Higher `priority` goes first in the queue, with ties in arrival order. Repeating an active ID does nothing. With `.ignoreMatchingKey`, matching non-nil `duplicateKey` values return the existing ID. Updates preserve identity and the timer. Exiting requests ignore updates. `dismissAll()` clears waiting requests before dismissing visible ones.

Overflow can queue, discard the incoming request, or dismiss the oldest or newest eligible card. Dragging, returning and busy cards are protected. Mounted exits hold their slot until animation completion, so their replacements need queue space. A full queue drops incoming work. Check `visibleIDs` and `queuedIDs` for admission. Lowering limits affects future admissions without interrupting active items.

Choose from nine anchors with `position`, `spacing` and `insets`. Automatic placement is top trailing on macOS and top center elsewhere. The overlay follows its parent's safe area and keyboard layout. Give it a full-window parent. Very tall cards scroll within their share of the available height, with swipe dismissal disabled while scrolling. Choose a modest visible limit in compact windows.

For multiple windows, own `@State private var center = ToastCenter()` at each scene root and use `.toastContainer(center: center)` with that same instance. The overlay leaves space outside cards interactive. A sheet, popover or full-screen cover can obscure the presenting root. Give that presentation its own container and center.

## Progress, cancellation and actions

```swift
var task = ToastItem(type: .progress, title: "Coast.zip", message: "16 of 25 MB",
                     duration: nil, style: .downloadManager, progress: 0.64)
task.primary = ToastAction("Cancel", role: .cancel) { _ in
    // Cancel your app's transfer here. The action dismisses the toast on return.
}
let id = toastCenter.show(task)
toastCenter.update(id: id, progress: 0.9)
toastCenter.update(id: id, type: .success, title: "Downloaded",
                   message: "", style: .solidConfirmation, progress: 1)
```

Use `setIndeterminate(id:)` to clear progress, or change the type to `.error` on failure. Values are clamped to 0...1. Completion preserves persistence. Call `toastCenter.dismiss(id)` when finished. The library handles notification state only. Connect the demo's sample actions to real work in your app.

Actions accept a localized title, optional symbol, role, appearance, haptic and a main-actor handler that can await work. Buttons run exclusively and pause the timer. Set `dismissAfter: false` to resume afterward. Dismissal cancels the handler task cooperatively. Capture owners weakly in stored closures and move expensive computation off the main actor.

## Custom SwiftUI

```swift
let saved = ToastItem(title: "Added to favorites", duration: nil).content { id in
    Button("Remove from favorites", systemImage: "star.slash") {
        toastCenter.dismiss(id)
    }
}
toastCenter.show(saved)
```

Custom content keeps the host, close slot, motion, feedback and queue. For an inert inline rendering use `ToastPreview(saved)`.

## Accessibility and localization

Localize app strings before constructing requests, for example `String(localized: "Saved")`. The package catalog supplies English, Spanish, Bengali and Arabic labels. The layout respects RTL direction and Dynamic Type. VoiceOver announcements can be disabled with `configuration.announces`. Use `accessibilityLabel` and `accessibilityHint` for app-specific meaning. The default accessible duration multiplier is two for VoiceOver or accessibility text sizes.

Native controls support keyboard and assistive navigation. A named dismissal action and Escape remain available even when the close slot is hidden. Reduce Motion substitutes a short fade. Reduce Transparency and Increased Contrast favor opaque surfaces. Glass uses guarded APIs with a material fallback. Check contrast when overriding colors. Use an alert for critical blocking decisions.

Set `configuration.hapticsEnabled = false` to disable feedback. Customize `show`, `dismiss`, `reverse`, `action` and `completion` in the center or item's `haptics`. Use `ToastHaptic.none` for silence, nil for inheritance, and `.custom(...)` for native sensory feedback. Output depends on hardware and system settings.

## Compatibility and troubleshooting

The distribution uses a SwiftPM binary target. Xcode downloads and verifies the framework automatically. iPhone, iPad and Apple Vision Pro devices use arm64. Mac and simulator bundles include arm64 and x86_64 where the installed SDK and runtime support them. The module name remains `CraftedToast`.

| Symptom | Check |
| --- | --- |
| Package fails to resolve | Confirm the release tag, Swift tools version, deployment floors and access to GitHub Releases. |
| Checksum mismatch | Stop installation. Report the version and expected checksum. Never bypass validation. |
| App builds but fails to load `@rpath/CraftedToast.framework` | Verify the framework is embedded in the app. In the app target’s **Runpath Search Paths**, keep `$(inherited)` and include `@executable_path/../Frameworks` for macOS or `@executable_path/Frameworks` for iOS, iPadOS and visionOS. |
| Module missing or duplicated | Link the product to the app and remove any second source or binary copy of the module. |
| Nothing appears | Keep the host mounted at full size and show on its center. Use a separate center for sheets and additional windows. |
| No sound or vibration | Sensory feedback depends on device support, user settings and the configured event. Try a physical device. |
| A preview looks static | `ToastPreview` is for layout. Run the example inside a container to exercise timing, animation and gestures. |

### Standalone macOS executables

With Swift 6.4.2, a command-line executable can build successfully while missing a runtime search path for the framework beside it. For a SwiftPM executable named `Consumer`, run this command from the package directory.

```sh
swift run -c release -Xlinker -rpath -Xlinker @executable_path Consumer
```

For SwiftUI app targets, follow the Xcode installation steps above.

## License

CraftedToast is proprietary freeware. You can embed the unmodified compiled framework in personal and commercial apps, including paid apps. Include the copyright notice and [license](https://github.com/mdabirhossain-dev/CraftedToast/blob/main/LICENSE) with your app, for example in its acknowledgments. You may adapt the integration examples. See the license for the full terms.

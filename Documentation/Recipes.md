# SwiftUI toast recipes

Attach `.toastContainer()` at the scene root and import `SwiftUI` and `CraftedToast`. Run these snippets on the main actor. The actions demonstrate feedback. Connect them to your own model before shipping.

[Back to the visual gallery](../README.md#style-gallery)

## microCapsule

```swift
let item = ToastItem(
    type: .success, title: "Link copied",
    duration: 5,
    style: .microCapsule)
toastCenter.show(item)
```

## textOnly

```swift
let item = ToastItem(
    type: .neutral, title: "Saved to drafts",
    duration: 5,
    style: .textOnly)
toastCenter.show(item)
```

## statusDot

```swift
let item = ToastItem(
    type: .online, title: "All systems online",
    duration: 5,
    style: .statusDot)
toastCenter.show(item)
```

## compactTwoLine

```swift
let item = ToastItem(
    type: .success, title: "Changes saved",
    message: "Synced across your devices", duration: 5,
    style: .compactTwoLine)
toastCenter.show(item)
```

## messenger

```swift
var item = ToastItem(
    type: .info, title: "Mina Chen",
    message: "Meet by the lake at six?", duration: 5,
    style: .messenger, motion: .init(entry: .leading, exit: .trailing))
item.metadata = "5:42 PM"
toastCenter.show(item)
```

## snackbar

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

## iconBubble

```swift
var item = ToastItem(
    type: .custom(.init(label: "Library", systemImage: "bookmark.fill", tint: .indigo)), title: "In your library",
    duration: 5,
    style: .iconBubble)
item.icon = Image(systemName: "bookmark.fill")
toastCenter.show(item)
```

## statusStrip

```swift
var item = ToastItem(
    type: .online, title: "Studio Wi-Fi",
    duration: 5,
    style: .statusStrip)
item.metadata = "5 GHz"
toastCenter.show(item)
```

## edgeBanner

```swift
let item = ToastItem(
    type: .warning, title: "Low storage",
    message: "Only 420 MB remaining", duration: 5,
    style: .edgeBanner)
toastCenter.show(item)
```

## solidConfirmation

```swift
let item = ToastItem(
    type: .success, title: "Trip booked",
    message: "Dhaka → Tokyo", duration: 5,
    style: .solidConfirmation)
toastCenter.show(item)
```

## outline

```swift
let item = ToastItem(
    type: .info, title: "Version 2.1 available",
    duration: 5,
    style: .outline)
toastCenter.show(item)
```

## floatingGlass

```swift
var item = ToastItem(
    type: .custom(.init(label: "Focus", systemImage: "moon.fill", tint: .indigo)), title: "Focus",
    message: "Until 6 PM", duration: 5,
    style: .floatingGlass)
item.icon = Image(systemName: "moon.fill")
toastCenter.show(item)
```

## linearProgress

```swift
let item = ToastItem(
    type: .progress, title: "Uploading photos",
    message: "0 of 50 files", duration: nil,
    style: .linearProgress, progress: 0)
let id = toastCenter.show(item)

// In the upload progress callback
toastCenter.update(id: id, message: "32 of 50 files", progress: 0.64)
```

## circularProgress

```swift
let item = ToastItem(
    type: .progress, title: "Rendering film",
    message: "About 2 min left", duration: nil,
    style: .circularProgress, progress: 0)
let id = toastCenter.show(item)

// When the renderer reports 64%
toastCenter.update(id: id, progress: 0.64)
```

## indeterminateLoading

```swift
let item = ToastItem(
    type: .loading, title: "Looking for devices…",
    duration: nil,
    style: .indeterminateLoading)
let id = toastCenter.show(item)

// When discovery finishes
toastCenter.dismiss(id)
```

## richInformation

```swift
var item = ToastItem(
    type: .info, title: "Design review",
    message: "The team moved your meeting to Friday at 10 AM.", duration: 5,
    style: .richInformation)
item.metadata = "Studio B · 45 min"
toastCenter.show(item)
```

## actionPrompt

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

## activitySummary

```swift
var item = ToastItem(
    type: .info, title: "In your workspace",
    duration: 5,
    style: .activitySummary)
item.details = ["Mina shared a draft", "Leo added a comment"]
item.avatars = ["person.crop.circle.fill", "person.crop.circle.badge.checkmark"].map { Image(systemName: $0) }
toastCenter.show(item)
```

## mediaThumbnail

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

## downloadManager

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

## connectivity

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

## expandable

```swift
let item = ToastItem(
    type: .info, title: "Release notes",
    message: "This update adds offline editing and shared collections.", duration: nil,
    style: .expandable)
toastCenter.show(item)
```

## countdown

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

## achievement

```swift
var item = ToastItem(
    type: .success, title: "Seven days in a row!",
    message: "Your longest streak yet", duration: 5,
    style: .achievement, motion: .init(preset: .bouncy))
item.appearance.accent = .orange
toastCenter.show(item)
```

## checklistSummary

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

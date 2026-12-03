# iOS and iPadOS · dhamma-download-ios

Build a native SwiftUI app following Apple's Human Interface Guidelines. Organize the repository around Catalog, Library, Reader, Playback and Downloads, with shared persistence and platform adapters. Consume the versioned fixtures from the [catalog contract](https://github.com/socheek-del/dhamma-download-web/blob/main/BLUEPRINT.md). [Apple Human Interface Guidelines](https://developer.apple.com/design/human-interface-guidelines/)

## Experience

Use native tabs for Browse, Search and Library on compact windows and a sidebar with a detail view where space permits. A mini-player above navigation opens Now Playing. In the reader, keep a page indicator, bookmark toggle and contents/bookmarks sheet accessible with VoiceOver. Adapt to iPad window resizing, portrait, landscape, Dynamic Type and safe areas. Keep focus on the selected page or control through transitions.

| Capability | Native design |
| --- | --- |
| Reader | Embed PDFKit's PDFView. Stage remote PDFs into a readable local file. An explicit download retains the file for offline use. Provide page navigation, zoom, selectable text and search where supported. Save multiple named bookmarks separately from last-read position. Test text order and scan handling with VoiceOver. [PDFKit](https://developer.apple.com/documentation/pdfkit) |
| Playback | One AVPlayer session owns remote or local playback. Use AVKit video controls, system audio session handling, Now Playing metadata and remote commands. Handle interruptions and headphone removal. Background audio, time seeking and resume work for saved tracks. [AVFoundation](https://developer.apple.com/av-foundation/) |
| Transfers | Use a background URLSession for direct files. Persist task identifiers and map callbacks to asset revisions. Move completed downloads to app-managed Application Support storage, excluded from backup for re-downloadable content. Keep bookmark and position records in a local database. [Background downloading](https://developer.apple.com/documentation/foundation/downloading-files-in-the-background) |

## Verification and delivery

Standard GitHub-hosted macOS runners build with a pinned supported Xcode toolchain and run unit and simulator UI tests. Exercise iPhone compact width and resizable iPad layouts, background transfer completion, media interruptions and offline cold launch. Schedule VoiceOver, audio-route and lock-screen checks on a signed TestFlight build. The workflow requires no local mobile build.

A protected release tag archives, signs and exports the build, then uploads to App Store Connect for TestFlight. Use the owner's team, distribution credentials and App Store Connect API access in a release-only environment. Confirm whether the existing listing and bundle identifier can be reused before setting the identifier. An existing-app upgrade needs a migration check against a previously installed build. Submit the tested build for store review and stage the rollout. [TestFlight](https://developer.apple.com/testflight/)

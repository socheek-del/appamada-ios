# Appamāda for iOS and iPadOS · appamada-ios

Build a native SwiftUI app following Apple's Human Interface Guidelines. Organize the repository around Catalog, Library, Reader, Playback and Downloads, with shared persistence and platform adapters. Consume the versioned fixtures from the [catalog contract](https://github.com/socheek-del/appamada-web/blob/main/BLUEPRINT.md). [Apple Human Interface Guidelines](https://developer.apple.com/design/human-interface-guidelines/)

## Status

Implementation step 1 is scaffolded as a checked-in Xcode project (`Appamada.xcodeproj`) with a SwiftUI app and a shared scheme.

- Written: Browse, Search and Library tabs with a sidebar-adaptable tab view, English and Burmese String Catalog entries, a SwiftData schema v1 with a migration plan, and Swift Testing coverage for bookmarks outliving a withdrawn catalog item and resume positions keyed by revision. Unsigned simulator CI builds and runs the tests on a GitHub macOS runner.
- Provisional: bundle identifier `org.appamada.ios`, iOS 18 minimum, and Burmese strings marked `needs_review` pending reviewer sign-off.
- Pending: a first hosted CI run, an app icon, and Mobbin research before design sign-off.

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

## Implementation order

Use the Mobbin MCP for screen and flow design decisions and cite the references in the design issue or PR. [Shared design research workflow](https://github.com/socheek-del/appamada-web/blob/main/IMPLEMENTATION.md#design-research--web-ios-and-android)

Start in parallel and track pending integrations using the [handoff protocol](https://github.com/socheek-del/appamada-web/blob/main/COORDINATION.md).

1. Start with the [shared runbook](https://github.com/socheek-del/appamada-web/blob/main/IMPLEMENTATION.md). Create the SwiftUI target, English and Burmese String Catalog entries, initial device database migration and unsigned simulator CI. Keep the project buildable on GitHub before store access is available.
2. Decode pinned fixture data and build the compact and regular navigation flows. Verify browse selection and Library records survive reloads and iPad resizing.
3. Integrate PDFKit with a staged local-file resolver. Implement file reuse, stable page coordinates, book search and multiple page bookmarks. Verify VoiceOver focus after a jump and after closing the reader.
4. Integrate AVPlayer and AVKit with one shared playback owner. Handle interruptions and route changes, write resume positions and test restoring a seek when opening a saved track.
5. Add URLSession background transfers with a stable session identifier and relaunch handoff. Validate a file before updating the database, reconcile orphaned entries and exercise process termination with fixtures in CI.
6. Test signing in a protected environment and archive on tags. Install a TestFlight build for background audio, interruption recovery, lock-screen commands, VoiceOver and real download lifecycle checks. Confirm whether an update needs a prior-build data migration before release.

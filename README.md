# Appamāda for iPhone and iPad

Build a SwiftUI Books list from the [shared API](https://github.com/socheek-del/appamada-web/blob/main/BLUEPRINT.md). Show title, available author and language, then View and Download. Preserve list position when returning from a book. Use the cached book index on offline launch.

Embed [PDFKit PDFView](https://developer.apple.com/documentation/pdfkit/pdfview) behind Appamāda controls for back, page and zoom. Use URLSession to stage the PDF in a temporary file. Validate and move it to Library/Caches under the asset ID and revision. Persist the title and last page, and reconcile metadata with files at startup. Reopen the local file in airplane mode. Respect Dynamic Type and VoiceOver on phone and iPad.

Download opens a document picker for exporting a verified file to Files. Preserve the private cache if the user cancels. Check successful export by evicting the cache and opening the saved PDF from Files.

Run ./init.sh to verify the blueprint baseline. Add a simulator build and tests to CI with the first app target. Verify the shared acceptance journey with a scanned Myanmar book and a text PDF.

Open Settings from Books or the reader to choose System, Light or Dark appearance and System, English or မြန်မာ interface language. Apply preferences immediately and persist them locally for offline use.

Use the [shared visual and typography guide](https://github.com/socheek-del/appamada-web/blob/main/DESIGN-RESEARCH.md) for native controls, monochrome themes and scalable English and Burmese text.

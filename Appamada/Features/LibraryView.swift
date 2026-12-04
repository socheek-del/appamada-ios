import SwiftUI

struct LibraryView: View {
    var body: some View {
        ContentUnavailableView(
            "Nothing saved yet",
            systemImage: "star",
            description: Text("Downloads, bookmarks and items in progress appear here.")
        )
        .navigationTitle("Library")
    }
}

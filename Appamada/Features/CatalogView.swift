import SwiftUI

struct CatalogView: View {
    var body: some View {
        ContentUnavailableView(
            "No catalog yet",
            systemImage: "books.vertical",
            description: Text("Published teachers, series and books will appear here.")
        )
        .navigationTitle("Browse")
    }
}

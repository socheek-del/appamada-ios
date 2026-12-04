import SwiftUI

struct SearchView: View {
    @State private var query = ""

    var body: some View {
        ContentUnavailableView.search(text: query)
            .navigationTitle("Search")
            .searchable(text: $query, prompt: "Search by title, teacher or alias")
    }
}

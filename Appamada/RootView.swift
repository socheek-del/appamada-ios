import SwiftUI

struct RootView: View {
    var body: some View {
        TabView {
            Tab("Browse", systemImage: "house") {
                NavigationStack {
                    CatalogView()
                }
            }

            Tab("Search", systemImage: "magnifyingglass", role: .search) {
                NavigationStack {
                    SearchView()
                }
            }

            Tab("Library", systemImage: "star") {
                NavigationStack {
                    LibraryView()
                }
            }
        }
        .tabViewStyle(.sidebarAdaptable)
    }
}

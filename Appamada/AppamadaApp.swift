import SwiftData
import SwiftUI

@main
struct AppamadaApp: App {
    private let container: ModelContainer

    init() {
        do {
            container = try ModelContainer.appamada()
        } catch {
            fatalError("Could not open the device database: \(error)")
        }
    }

    var body: some Scene {
        WindowGroup {
            RootView()
        }
        .modelContainer(container)
    }
}

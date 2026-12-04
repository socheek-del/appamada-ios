import Foundation
import SwiftData
import Testing
@testable import Appamada

@MainActor
struct PersistenceTests {
    // A temporary container trapped on first use in CI, so hold it for the test's lifetime.
    let container: ModelContainer

    init() throws {
        container = try ModelContainer.appamada(inMemory: true)
    }

    @Test func bookmarksOutliveWithdrawnCatalogItem() throws {
        let context = container.mainContext
        context.insert(
            CatalogItem(
                itemId: "item-1",
                title: "Sample book",
                contentLanguage: "my",
                sourcePageUrl: "https://example.org/items/item-1"
            )
        )
        context.insert(
            Bookmark(
                bookmarkId: "bookmark-1",
                itemId: "item-1",
                assetId: "asset-1",
                revision: "r1",
                pageIndex: 4,
                createdAt: .now
            )
        )
        try context.save()

        let withdrawn = try context.fetch(
            FetchDescriptor<CatalogItem>(predicate: #Predicate<CatalogItem> { $0.itemId == "item-1" })
        )
        for item in withdrawn {
            context.delete(item)
        }
        try context.save()

        let bookmarks = try context.fetch(FetchDescriptor<Bookmark>())
        #expect(bookmarks.map(\.bookmarkId) == ["bookmark-1"])
    }

    @Test func resumePositionIsKeyedByRevision() throws {
        let context = container.mainContext
        context.insert(ResumePosition(assetId: "asset-1", revision: "r1", pageIndex: 3, updatedAt: .now))
        context.insert(ResumePosition(assetId: "asset-1", revision: "r2", pageIndex: 9, updatedAt: .now))
        try context.save()

        let positions = try context.fetch(
            FetchDescriptor<ResumePosition>(sortBy: [SortDescriptor(\.revision)])
        )
        #expect(positions.map(\.pageIndex) == [3, 9])
    }
}

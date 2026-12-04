import Foundation
import SwiftData

enum AppamadaSchemaV1: VersionedSchema {
    static let versionIdentifier = Schema.Version(1, 0, 0)

    static var models: [any PersistentModel.Type] {
        [CatalogItem.self, Asset.self, Transfer.self, ResumePosition.self, Bookmark.self]
    }
}

enum AppamadaMigrationPlan: SchemaMigrationPlan {
    static var schemas: [any VersionedSchema.Type] {
        [AppamadaSchemaV1.self]
    }

    static var stages: [MigrationStage] {
        []
    }
}

extension ModelContainer {
    static func appamada(inMemory: Bool = false) throws -> ModelContainer {
        if !inMemory {
            try FileManager.default.createDirectory(
                at: URL.applicationSupportDirectory,
                withIntermediateDirectories: true
            )
        }
        return try ModelContainer(
            for: Schema(versionedSchema: AppamadaSchemaV1.self),
            migrationPlan: AppamadaMigrationPlan.self,
            configurations: ModelConfiguration(isStoredInMemoryOnly: inMemory)
        )
    }
}

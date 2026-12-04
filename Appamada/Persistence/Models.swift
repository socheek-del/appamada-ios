import Foundation
import SwiftData

enum AssetKind: String, Codable, CaseIterable {
    case pdf, audio, video
}

enum TransferState: String, Codable, CaseIterable {
    case queued, transferring, paused, failed, available
}

// No relationships: bookmarks, progress and transfers must outlive a catalog item that is withdrawn.

@Model
final class CatalogItem {
    @Attribute(.unique) var itemId: String
    var title: String
    var contentLanguage: String
    var collectionId: String?
    var sequence: Int?
    var sourcePageUrl: String

    init(
        itemId: String,
        title: String,
        contentLanguage: String,
        collectionId: String? = nil,
        sequence: Int? = nil,
        sourcePageUrl: String
    ) {
        self.itemId = itemId
        self.title = title
        self.contentLanguage = contentLanguage
        self.collectionId = collectionId
        self.sequence = sequence
        self.sourcePageUrl = sourcePageUrl
    }
}

@Model
final class Asset {
    #Index<Asset>([\.itemId])

    @Attribute(.unique) var assetId: String
    var itemId: String
    var kind: AssetKind
    var revision: String
    var originalUrl: String
    var deliveryUrl: String
    var byteCount: Int64?

    init(
        assetId: String,
        itemId: String,
        kind: AssetKind,
        revision: String,
        originalUrl: String,
        deliveryUrl: String,
        byteCount: Int64? = nil
    ) {
        self.assetId = assetId
        self.itemId = itemId
        self.kind = kind
        self.revision = revision
        self.originalUrl = originalUrl
        self.deliveryUrl = deliveryUrl
        self.byteCount = byteCount
    }
}

@Model
final class Transfer {
    #Unique<Transfer>([\.assetId, \.revision])

    var assetId: String
    var revision: String
    var state: TransferState
    var bytesTransferred: Int64
    var byteCount: Int64?
    var partialFileName: String?
    var committedFileName: String?
    var externalDownloadId: String?
    var updatedAt: Date

    init(
        assetId: String,
        revision: String,
        state: TransferState,
        bytesTransferred: Int64 = 0,
        byteCount: Int64? = nil,
        partialFileName: String? = nil,
        committedFileName: String? = nil,
        externalDownloadId: String? = nil,
        updatedAt: Date
    ) {
        self.assetId = assetId
        self.revision = revision
        self.state = state
        self.bytesTransferred = bytesTransferred
        self.byteCount = byteCount
        self.partialFileName = partialFileName
        self.committedFileName = committedFileName
        self.externalDownloadId = externalDownloadId
        self.updatedAt = updatedAt
    }
}

@Model
final class ResumePosition {
    #Unique<ResumePosition>([\.assetId, \.revision])

    var assetId: String
    var revision: String
    var pageIndex: Int?
    var pageOffset: Double?
    var playbackPositionMs: Int64?
    var updatedAt: Date

    init(
        assetId: String,
        revision: String,
        pageIndex: Int? = nil,
        pageOffset: Double? = nil,
        playbackPositionMs: Int64? = nil,
        updatedAt: Date
    ) {
        self.assetId = assetId
        self.revision = revision
        self.pageIndex = pageIndex
        self.pageOffset = pageOffset
        self.playbackPositionMs = playbackPositionMs
        self.updatedAt = updatedAt
    }
}

@Model
final class Bookmark {
    #Index<Bookmark>([\.assetId])

    @Attribute(.unique) var bookmarkId: String
    var itemId: String
    var assetId: String
    var revision: String
    var pageIndex: Int?
    var positionMs: Int64?
    var label: String?
    var createdAt: Date

    init(
        bookmarkId: String,
        itemId: String,
        assetId: String,
        revision: String,
        pageIndex: Int? = nil,
        positionMs: Int64? = nil,
        label: String? = nil,
        createdAt: Date
    ) {
        self.bookmarkId = bookmarkId
        self.itemId = itemId
        self.assetId = assetId
        self.revision = revision
        self.pageIndex = pageIndex
        self.positionMs = positionMs
        self.label = label
        self.createdAt = createdAt
    }
}

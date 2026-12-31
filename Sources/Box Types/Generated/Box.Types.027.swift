public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrashWebLinkRestored: Hashable, Sendable, JSON.Coded {
        public var sequenceId: String
        public var pathCollection: Box.TrashWebLinkRestored.PathCollection
        public var type: String?
        public var id: String?
        public var etag: String?
        public var name: String?
        public var url: String?
        public var parent: Box.FolderMini?
        public var description: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var trashedAt: String?
        public var purgedAt: String?
        public var createdBy: Box.UserMini?
        public var modifiedBy: Box.UserMini?
        public var ownedBy: Box.UserMini?
        public var sharedLink: String?
        public var itemStatus: Box.TrashWebLinkRestored.ItemStatus?

        public init(
            sequenceId: String,
            pathCollection: Box.TrashWebLinkRestored.PathCollection,
            type: String? = nil,
            id: String? = nil,
            etag: String? = nil,
            name: String? = nil,
            url: String? = nil,
            parent: Box.FolderMini? = nil,
            description: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            trashedAt: String? = nil,
            purgedAt: String? = nil,
            createdBy: Box.UserMini? = nil,
            modifiedBy: Box.UserMini? = nil,
            ownedBy: Box.UserMini? = nil,
            sharedLink: String? = nil,
            itemStatus: Box.TrashWebLinkRestored.ItemStatus? = nil
        ) {
            self.sequenceId = sequenceId
            self.pathCollection = pathCollection
            self.type = type
            self.id = id
            self.etag = etag
            self.name = name
            self.url = url
            self.parent = parent
            self.description = description
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
            self.trashedAt = trashedAt
            self.purgedAt = purgedAt
            self.createdBy = createdBy
            self.modifiedBy = modifiedBy
            self.ownedBy = ownedBy
            self.sharedLink = sharedLink
            self.itemStatus = itemStatus
        }
    }
}

extension Box.TrashWebLinkRestored.ItemStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "trashed": .trashed
            case "deleted": .deleted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .trashed: "trashed"
        case .deleted: "deleted"
        case .other(let value): value
        }
    }
}

extension Box.TrashWebLinkRestored {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PathCollection: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64
        public var entries: [Box.FolderMini]

        public init(totalCount: Int64, entries: [Box.FolderMini]) {
            self.totalCount = totalCount
            self.entries = entries
        }
    }
}

extension Box.TrashWebLinkRestored {
    public enum ItemStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case trashed
        case deleted
        case other(String)
    }
}

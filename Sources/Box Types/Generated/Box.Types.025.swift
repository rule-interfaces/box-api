public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrashWebLink: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var id: String?
        public var sequenceId: String?
        public var etag: String?
        public var name: String?
        public var url: String?
        public var parent: Box.FolderMini?
        public var description: String?
        public var pathCollection: Box.TrashWebLink.PathCollection?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var trashedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var purgedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdBy: Box.UserMini?
        public var modifiedBy: Box.UserMini?
        public var ownedBy: Box.UserMini?
        public var sharedLink: String?
        public var itemStatus: Box.TrashWebLink.ItemStatus?

        public init(
            type: String? = nil,
            id: String? = nil,
            sequenceId: String? = nil,
            etag: String? = nil,
            name: String? = nil,
            url: String? = nil,
            parent: Box.FolderMini? = nil,
            description: String? = nil,
            pathCollection: Box.TrashWebLink.PathCollection? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            trashedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            purgedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBy: Box.UserMini? = nil,
            modifiedBy: Box.UserMini? = nil,
            ownedBy: Box.UserMini? = nil,
            sharedLink: String? = nil,
            itemStatus: Box.TrashWebLink.ItemStatus? = nil
        ) {
            self.type = type
            self.id = id
            self.sequenceId = sequenceId
            self.etag = etag
            self.name = name
            self.url = url
            self.parent = parent
            self.description = description
            self.pathCollection = pathCollection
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

extension Box.TrashWebLink.PathCollection {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Entries: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var id: String?
        public var sequenceId: String?
        public var etag: String?
        public var name: String?

        public init(type: String? = nil, id: String? = nil, sequenceId: String? = nil, etag: String? = nil, name: String? = nil) {
            self.type = type
            self.id = id
            self.sequenceId = sequenceId
            self.etag = etag
            self.name = name
        }
    }
}

extension Box.TrashWebLink.ItemStatus {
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

extension Box.TrashWebLink {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PathCollection: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64
        public var entries: [Box.TrashWebLink.PathCollection.Entries]

        public init(totalCount: Int64, entries: [Box.TrashWebLink.PathCollection.Entries]) {
            self.totalCount = totalCount
            self.entries = entries
        }
    }
}

extension Box.TrashWebLink {
    public enum ItemStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case trashed
        case deleted
        case other(String)
    }
}

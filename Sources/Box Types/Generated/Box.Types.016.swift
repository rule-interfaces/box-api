public import Box_Types_1
public import Coder
public import Email
import Email_JSON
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
        public var parent: Box.TrashWebLinkRestored.Parent?
        public var description: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var trashedAt: String?
        public var purgedAt: String?
        public var createdBy: Box.TrashWebLinkRestored.CreatedBy?
        public var modifiedBy: Box.TrashWebLinkRestored.ModifiedBy?
        public var ownedBy: Box.TrashWebLinkRestored.OwnedBy?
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
            parent: Box.TrashWebLinkRestored.Parent? = nil,
            description: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            trashedAt: String? = nil,
            purgedAt: String? = nil,
            createdBy: Box.TrashWebLinkRestored.CreatedBy? = nil,
            modifiedBy: Box.TrashWebLinkRestored.ModifiedBy? = nil,
            ownedBy: Box.TrashWebLinkRestored.OwnedBy? = nil,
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

extension Box.TrashWebLinkRestored.Parent.TypeValue {
    public var description: String { rawValue }
}

extension Box.TrashWebLinkRestored.Parent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case folder
    }
}

extension Box.TrashWebLinkRestored.CreatedBy.TypeValue {
    public var description: String { rawValue }
}

extension Box.TrashWebLinkRestored.CreatedBy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Box.TrashWebLinkRestored.ModifiedBy.TypeValue {
    public var description: String { rawValue }
}

extension Box.TrashWebLinkRestored.ModifiedBy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Box.TrashWebLinkRestored.OwnedBy.TypeValue {
    public var description: String { rawValue }
}

extension Box.TrashWebLinkRestored.OwnedBy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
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
    public struct Parent: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.TrashWebLinkRestored.Parent.TypeValue
        public var etag: String?
        public var sequenceId: String?
        public var name: String?

        public init(id: String, etag: String? = nil, sequenceId: String? = nil, name: String? = nil) {
            self.id = id
            self.etag = etag
            self.sequenceId = sequenceId
            self.name = name
            self.type = .folder
        }

        private init(id: String, type: Box.TrashWebLinkRestored.Parent.TypeValue, etag: String?, sequenceId: String?, name: String?) {
            self.id = id
            self.type = type
            self.etag = etag
            self.sequenceId = sequenceId
            self.name = name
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
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatedBy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.TrashWebLinkRestored.CreatedBy.TypeValue
        public var name: String?
        public var login: Coder::Coder.Text<Email::Email.Address>?

        public init(id: String, name: String? = nil, login: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.id = id
            self.name = name
            self.login = login
            self.type = .user
        }

        private init(id: String, type: Box.TrashWebLinkRestored.CreatedBy.TypeValue, name: String?, login: Coder::Coder.Text<Email::Email.Address>?) {
            self.id = id
            self.type = type
            self.name = name
            self.login = login
        }
    }
}

extension Box.TrashWebLinkRestored {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModifiedBy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.TrashWebLinkRestored.ModifiedBy.TypeValue
        public var name: String?
        public var login: Coder::Coder.Text<Email::Email.Address>?

        public init(id: String, name: String? = nil, login: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.id = id
            self.name = name
            self.login = login
            self.type = .user
        }

        private init(id: String, type: Box.TrashWebLinkRestored.ModifiedBy.TypeValue, name: String?, login: Coder::Coder.Text<Email::Email.Address>?) {
            self.id = id
            self.type = type
            self.name = name
            self.login = login
        }
    }
}

extension Box.TrashWebLinkRestored {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OwnedBy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.TrashWebLinkRestored.OwnedBy.TypeValue
        public var name: String?
        public var login: Coder::Coder.Text<Email::Email.Address>?

        public init(id: String, name: String? = nil, login: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.id = id
            self.name = name
            self.login = login
            self.type = .user
        }

        private init(id: String, type: Box.TrashWebLinkRestored.OwnedBy.TypeValue, name: String?, login: Coder::Coder.Text<Email::Email.Address>?) {
            self.id = id
            self.type = type
            self.name = name
            self.login = login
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

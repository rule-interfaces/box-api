public import Coder
public import Email
import Email_JSON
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
        public var parent: Box.TrashWebLink.Parent?
        public var description: String?
        public var pathCollection: Box.TrashWebLink.PathCollection?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var trashedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var purgedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdBy: Box.TrashWebLink.CreatedBy?
        public var modifiedBy: Box.TrashWebLink.ModifiedBy?
        public var ownedBy: Box.TrashWebLink.OwnedBy?
        public var sharedLink: String?
        public var itemStatus: Box.TrashWebLink.ItemStatus?

        public init(
            type: String? = nil,
            id: String? = nil,
            sequenceId: String? = nil,
            etag: String? = nil,
            name: String? = nil,
            url: String? = nil,
            parent: Box.TrashWebLink.Parent? = nil,
            description: String? = nil,
            pathCollection: Box.TrashWebLink.PathCollection? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            trashedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            purgedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBy: Box.TrashWebLink.CreatedBy? = nil,
            modifiedBy: Box.TrashWebLink.ModifiedBy? = nil,
            ownedBy: Box.TrashWebLink.OwnedBy? = nil,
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

extension Box.TrashWebLink.Parent.TypeValue {
    public var description: String { rawValue }
}

extension Box.TrashWebLink.Parent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case folder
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

extension Box.TrashWebLink.CreatedBy.TypeValue {
    public var description: String { rawValue }
}

extension Box.TrashWebLink.CreatedBy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Box.TrashWebLink.ModifiedBy.TypeValue {
    public var description: String { rawValue }
}

extension Box.TrashWebLink.ModifiedBy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Box.TrashWebLink.OwnedBy.TypeValue {
    public var description: String { rawValue }
}

extension Box.TrashWebLink.OwnedBy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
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
    public struct Parent: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.TrashWebLink.Parent.TypeValue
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

        private init(id: String, type: Box.TrashWebLink.Parent.TypeValue, etag: String?, sequenceId: String?, name: String?) {
            self.id = id
            self.type = type
            self.etag = etag
            self.sequenceId = sequenceId
            self.name = name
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
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatedBy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.TrashWebLink.CreatedBy.TypeValue
        public var name: String?
        public var login: Coder::Coder.Text<Email::Email.Address>?

        public init(id: String, name: String? = nil, login: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.id = id
            self.name = name
            self.login = login
            self.type = .user
        }

        private init(id: String, type: Box.TrashWebLink.CreatedBy.TypeValue, name: String?, login: Coder::Coder.Text<Email::Email.Address>?) {
            self.id = id
            self.type = type
            self.name = name
            self.login = login
        }
    }
}

extension Box.TrashWebLink {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModifiedBy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.TrashWebLink.ModifiedBy.TypeValue
        public var name: String?
        public var login: Coder::Coder.Text<Email::Email.Address>?

        public init(id: String, name: String? = nil, login: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.id = id
            self.name = name
            self.login = login
            self.type = .user
        }

        private init(id: String, type: Box.TrashWebLink.ModifiedBy.TypeValue, name: String?, login: Coder::Coder.Text<Email::Email.Address>?) {
            self.id = id
            self.type = type
            self.name = name
            self.login = login
        }
    }
}

extension Box.TrashWebLink {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OwnedBy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.TrashWebLink.OwnedBy.TypeValue
        public var name: String?
        public var login: Coder::Coder.Text<Email::Email.Address>?

        public init(id: String, name: String? = nil, login: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.id = id
            self.name = name
            self.login = login
            self.type = .user
        }

        private init(id: String, type: Box.TrashWebLink.OwnedBy.TypeValue, name: String?, login: Coder::Coder.Text<Email::Email.Address>?) {
            self.id = id
            self.type = type
            self.name = name
            self.login = login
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

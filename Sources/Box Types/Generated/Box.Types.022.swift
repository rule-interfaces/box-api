public import Coder
public import Email
import Email_JSON
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrashFolder: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.TrashFolder.TypeValue
        public var name: String
        public var description: String
        public var size: Int64
        public var pathCollection: Box.TrashFolder.PathCollection
        public var createdBy: Box.TrashFolder.CreatedBy
        public var modifiedBy: Box.TrashFolder.ModifiedBy
        public var ownedBy: Box.TrashFolder.OwnedBy
        public var itemStatus: Box.TrashFolder.ItemStatus
        public var etag: String?
        public var sequenceId: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var trashedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var purgedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var contentCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var contentModifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var sharedLink: String?
        public var folderUploadEmail: String?
        public var parent: Box.TrashFolder.Parent?

        @inline(never)
        public init(
            id: String,
            name: String,
            description: String,
            size: Int64,
            pathCollection: Box.TrashFolder.PathCollection,
            createdBy: Box.TrashFolder.CreatedBy,
            modifiedBy: Box.TrashFolder.ModifiedBy,
            ownedBy: Box.TrashFolder.OwnedBy,
            itemStatus: Box.TrashFolder.ItemStatus,
            etag: String? = nil,
            sequenceId: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            trashedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            purgedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            contentCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            contentModifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sharedLink: String? = nil,
            folderUploadEmail: String? = nil,
            parent: Box.TrashFolder.Parent? = nil
        ) {
            self.id = id
            self.name = name
            self.description = description
            self.size = size
            self.pathCollection = pathCollection
            self.createdBy = createdBy
            self.modifiedBy = modifiedBy
            self.ownedBy = ownedBy
            self.itemStatus = itemStatus
            self.etag = etag
            self.sequenceId = sequenceId
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
            self.trashedAt = trashedAt
            self.purgedAt = purgedAt
            self.contentCreatedAt = contentCreatedAt
            self.contentModifiedAt = contentModifiedAt
            self.sharedLink = sharedLink
            self.folderUploadEmail = folderUploadEmail
            self.parent = parent
            self.type = .folder
        }

        private init(
            id: String,
            type: Box.TrashFolder.TypeValue,
            name: String,
            description: String,
            size: Int64,
            pathCollection: Box.TrashFolder.PathCollection,
            createdBy: Box.TrashFolder.CreatedBy,
            modifiedBy: Box.TrashFolder.ModifiedBy,
            ownedBy: Box.TrashFolder.OwnedBy,
            itemStatus: Box.TrashFolder.ItemStatus,
            etag: String?,
            sequenceId: String?,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            trashedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            purgedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            contentCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            contentModifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            sharedLink: String?,
            folderUploadEmail: String?,
            parent: Box.TrashFolder.Parent?
        ) {
            self.id = id
            self.type = type
            self.name = name
            self.description = description
            self.size = size
            self.pathCollection = pathCollection
            self.createdBy = createdBy
            self.modifiedBy = modifiedBy
            self.ownedBy = ownedBy
            self.itemStatus = itemStatus
            self.etag = etag
            self.sequenceId = sequenceId
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
            self.trashedAt = trashedAt
            self.purgedAt = purgedAt
            self.contentCreatedAt = contentCreatedAt
            self.contentModifiedAt = contentModifiedAt
            self.sharedLink = sharedLink
            self.folderUploadEmail = folderUploadEmail
            self.parent = parent
        }
    }
}

extension Box.TrashFolder.TypeValue {
    public var description: String { rawValue }
}

extension Box.TrashFolder.PathCollection {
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

extension Box.TrashFolder.CreatedBy.TypeValue {
    public var description: String { rawValue }
}

extension Box.TrashFolder.CreatedBy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Box.TrashFolder.ModifiedBy.TypeValue {
    public var description: String { rawValue }
}

extension Box.TrashFolder.ModifiedBy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Box.TrashFolder.OwnedBy.TypeValue {
    public var description: String { rawValue }
}

extension Box.TrashFolder.OwnedBy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Box.TrashFolder.Parent.TypeValue {
    public var description: String { rawValue }
}

extension Box.TrashFolder.Parent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case folder
    }
}

extension Box.TrashFolder.ItemStatus {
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

extension Box.TrashFolder {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case folder
    }
}

extension Box.TrashFolder {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PathCollection: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64
        public var entries: [Box.TrashFolder.PathCollection.Entries]

        public init(totalCount: Int64, entries: [Box.TrashFolder.PathCollection.Entries]) {
            self.totalCount = totalCount
            self.entries = entries
        }
    }
}

extension Box.TrashFolder {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatedBy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.TrashFolder.CreatedBy.TypeValue
        public var name: String?
        public var login: Coder::Coder.Text<Email::Email.Address>?

        public init(id: String, name: String? = nil, login: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.id = id
            self.name = name
            self.login = login
            self.type = .user
        }

        private init(id: String, type: Box.TrashFolder.CreatedBy.TypeValue, name: String?, login: Coder::Coder.Text<Email::Email.Address>?) {
            self.id = id
            self.type = type
            self.name = name
            self.login = login
        }
    }
}

extension Box.TrashFolder {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModifiedBy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.TrashFolder.ModifiedBy.TypeValue
        public var name: String?
        public var login: Coder::Coder.Text<Email::Email.Address>?

        public init(id: String, name: String? = nil, login: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.id = id
            self.name = name
            self.login = login
            self.type = .user
        }

        private init(id: String, type: Box.TrashFolder.ModifiedBy.TypeValue, name: String?, login: Coder::Coder.Text<Email::Email.Address>?) {
            self.id = id
            self.type = type
            self.name = name
            self.login = login
        }
    }
}

extension Box.TrashFolder {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OwnedBy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.TrashFolder.OwnedBy.TypeValue
        public var name: String?
        public var login: Coder::Coder.Text<Email::Email.Address>?

        public init(id: String, name: String? = nil, login: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.id = id
            self.name = name
            self.login = login
            self.type = .user
        }

        private init(id: String, type: Box.TrashFolder.OwnedBy.TypeValue, name: String?, login: Coder::Coder.Text<Email::Email.Address>?) {
            self.id = id
            self.type = type
            self.name = name
            self.login = login
        }
    }
}

extension Box.TrashFolder {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parent: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.TrashFolder.Parent.TypeValue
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

        private init(id: String, type: Box.TrashFolder.Parent.TypeValue, etag: String?, sequenceId: String?, name: String?) {
            self.id = id
            self.type = type
            self.etag = etag
            self.sequenceId = sequenceId
            self.name = name
        }
    }
}

extension Box.TrashFolder {
    public enum ItemStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case trashed
        case deleted
        case other(String)
    }
}

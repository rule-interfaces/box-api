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
    public struct TrashFileRestored: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.TrashFileRestored.TypeValue
        public var sequenceId: String
        public var sha1: String
        public var description: String
        public var size: Int64
        public var pathCollection: Box.TrashFileRestored.PathCollection
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var modifiedBy: Box.TrashFileRestored.ModifiedBy
        public var ownedBy: Box.TrashFileRestored.OwnedBy
        public var itemStatus: Box.TrashFileRestored.ItemStatus
        public var etag: String?
        public var name: String?
        public var fileVersion: Box.TrashFileRestored.FileVersion?
        public var trashedAt: String?
        public var purgedAt: String?
        public var contentCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var contentModifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdBy: Box.TrashFileRestored.CreatedBy?
        public var sharedLink: String?
        public var parent: Box.TrashFileRestored.Parent?

        public init(
            id: String,
            sequenceId: String,
            sha1: String,
            description: String,
            size: Int64,
            pathCollection: Box.TrashFileRestored.PathCollection,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            modifiedBy: Box.TrashFileRestored.ModifiedBy,
            ownedBy: Box.TrashFileRestored.OwnedBy,
            itemStatus: Box.TrashFileRestored.ItemStatus,
            etag: String? = nil,
            name: String? = nil,
            fileVersion: Box.TrashFileRestored.FileVersion? = nil,
            trashedAt: String? = nil,
            purgedAt: String? = nil,
            contentCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            contentModifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBy: Box.TrashFileRestored.CreatedBy? = nil,
            sharedLink: String? = nil,
            parent: Box.TrashFileRestored.Parent? = nil
        ) {
            self.id = id
            self.sequenceId = sequenceId
            self.sha1 = sha1
            self.description = description
            self.size = size
            self.pathCollection = pathCollection
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
            self.modifiedBy = modifiedBy
            self.ownedBy = ownedBy
            self.itemStatus = itemStatus
            self.etag = etag
            self.name = name
            self.fileVersion = fileVersion
            self.trashedAt = trashedAt
            self.purgedAt = purgedAt
            self.contentCreatedAt = contentCreatedAt
            self.contentModifiedAt = contentModifiedAt
            self.createdBy = createdBy
            self.sharedLink = sharedLink
            self.parent = parent
            self.type = .file
        }

        private init(
            id: String,
            type: Box.TrashFileRestored.TypeValue,
            sequenceId: String,
            sha1: String,
            description: String,
            size: Int64,
            pathCollection: Box.TrashFileRestored.PathCollection,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            modifiedBy: Box.TrashFileRestored.ModifiedBy,
            ownedBy: Box.TrashFileRestored.OwnedBy,
            itemStatus: Box.TrashFileRestored.ItemStatus,
            etag: String?,
            name: String?,
            fileVersion: Box.TrashFileRestored.FileVersion?,
            trashedAt: String?,
            purgedAt: String?,
            contentCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            contentModifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            createdBy: Box.TrashFileRestored.CreatedBy?,
            sharedLink: String?,
            parent: Box.TrashFileRestored.Parent?
        ) {
            self.id = id
            self.type = type
            self.sequenceId = sequenceId
            self.sha1 = sha1
            self.description = description
            self.size = size
            self.pathCollection = pathCollection
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
            self.modifiedBy = modifiedBy
            self.ownedBy = ownedBy
            self.itemStatus = itemStatus
            self.etag = etag
            self.name = name
            self.fileVersion = fileVersion
            self.trashedAt = trashedAt
            self.purgedAt = purgedAt
            self.contentCreatedAt = contentCreatedAt
            self.contentModifiedAt = contentModifiedAt
            self.createdBy = createdBy
            self.sharedLink = sharedLink
            self.parent = parent
        }
    }
}

extension Box.TrashFileRestored.TypeValue {
    public var description: String { rawValue }
}

extension Box.TrashFileRestored.FileVersion.TypeValue {
    public var description: String { rawValue }
}

extension Box.TrashFileRestored.FileVersion {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileVersion = "file_version"
    }
}

extension Box.TrashFileRestored.CreatedBy.TypeValue {
    public var description: String { rawValue }
}

extension Box.TrashFileRestored.CreatedBy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Box.TrashFileRestored.ModifiedBy.TypeValue {
    public var description: String { rawValue }
}

extension Box.TrashFileRestored.ModifiedBy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Box.TrashFileRestored.OwnedBy.TypeValue {
    public var description: String { rawValue }
}

extension Box.TrashFileRestored.OwnedBy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Box.TrashFileRestored.Parent.TypeValue {
    public var description: String { rawValue }
}

extension Box.TrashFileRestored.Parent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case folder
    }
}

extension Box.TrashFileRestored.ItemStatus {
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

extension Box.TrashFileRestored {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case file
    }
}

extension Box.TrashFileRestored {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileVersion: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.TrashFileRestored.FileVersion.TypeValue
        public var sha1: String?

        public init(id: String, sha1: String? = nil) {
            self.id = id
            self.sha1 = sha1
            self.type = .fileVersion
        }

        private init(id: String, type: Box.TrashFileRestored.FileVersion.TypeValue, sha1: String?) {
            self.id = id
            self.type = type
            self.sha1 = sha1
        }
    }
}

extension Box.TrashFileRestored {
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

extension Box.TrashFileRestored {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatedBy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.TrashFileRestored.CreatedBy.TypeValue
        public var name: String?
        public var login: Coder::Coder.Text<Email::Email.Address>?

        public init(id: String, name: String? = nil, login: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.id = id
            self.name = name
            self.login = login
            self.type = .user
        }

        private init(id: String, type: Box.TrashFileRestored.CreatedBy.TypeValue, name: String?, login: Coder::Coder.Text<Email::Email.Address>?) {
            self.id = id
            self.type = type
            self.name = name
            self.login = login
        }
    }
}

extension Box.TrashFileRestored {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModifiedBy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.TrashFileRestored.ModifiedBy.TypeValue
        public var name: String?
        public var login: Coder::Coder.Text<Email::Email.Address>?

        public init(id: String, name: String? = nil, login: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.id = id
            self.name = name
            self.login = login
            self.type = .user
        }

        private init(id: String, type: Box.TrashFileRestored.ModifiedBy.TypeValue, name: String?, login: Coder::Coder.Text<Email::Email.Address>?) {
            self.id = id
            self.type = type
            self.name = name
            self.login = login
        }
    }
}

extension Box.TrashFileRestored {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OwnedBy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.TrashFileRestored.OwnedBy.TypeValue
        public var name: String?
        public var login: Coder::Coder.Text<Email::Email.Address>?

        public init(id: String, name: String? = nil, login: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.id = id
            self.name = name
            self.login = login
            self.type = .user
        }

        private init(id: String, type: Box.TrashFileRestored.OwnedBy.TypeValue, name: String?, login: Coder::Coder.Text<Email::Email.Address>?) {
            self.id = id
            self.type = type
            self.name = name
            self.login = login
        }
    }
}

extension Box.TrashFileRestored {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parent: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.TrashFileRestored.Parent.TypeValue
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

        private init(id: String, type: Box.TrashFileRestored.Parent.TypeValue, etag: String?, sequenceId: String?, name: String?) {
            self.id = id
            self.type = type
            self.etag = etag
            self.sequenceId = sequenceId
            self.name = name
        }
    }
}

extension Box.TrashFileRestored {
    public enum ItemStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case trashed
        case deleted
        case other(String)
    }
}

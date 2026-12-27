public import Coder
public import Email
import Email_JSON
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrashFile: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.TrashFile.TypeValue
        public var sequenceId: String
        public var sha1: String
        public var description: String
        public var size: Int64
        public var pathCollection: Box.TrashFile.PathCollection
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var modifiedBy: Box.TrashFile.ModifiedBy
        public var ownedBy: Box.TrashFile.OwnedBy
        public var itemStatus: Box.TrashFile.ItemStatus
        public var etag: String?
        public var name: String?
        public var fileVersion: Box.TrashFile.FileVersion?
        public var trashedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var purgedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var contentCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var contentModifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdBy: Box.TrashFile.CreatedBy?
        public var sharedLink: String?
        public var parent: Box.TrashFile.Parent?

        public init(
            id: String,
            sequenceId: String,
            sha1: String,
            description: String,
            size: Int64,
            pathCollection: Box.TrashFile.PathCollection,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            modifiedBy: Box.TrashFile.ModifiedBy,
            ownedBy: Box.TrashFile.OwnedBy,
            itemStatus: Box.TrashFile.ItemStatus,
            etag: String? = nil,
            name: String? = nil,
            fileVersion: Box.TrashFile.FileVersion? = nil,
            trashedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            purgedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            contentCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            contentModifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBy: Box.TrashFile.CreatedBy? = nil,
            sharedLink: String? = nil,
            parent: Box.TrashFile.Parent? = nil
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
            type: Box.TrashFile.TypeValue,
            sequenceId: String,
            sha1: String,
            description: String,
            size: Int64,
            pathCollection: Box.TrashFile.PathCollection,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            modifiedBy: Box.TrashFile.ModifiedBy,
            ownedBy: Box.TrashFile.OwnedBy,
            itemStatus: Box.TrashFile.ItemStatus,
            etag: String?,
            name: String?,
            fileVersion: Box.TrashFile.FileVersion?,
            trashedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            purgedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            contentCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            contentModifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            createdBy: Box.TrashFile.CreatedBy?,
            sharedLink: String?,
            parent: Box.TrashFile.Parent?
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

extension Box.TrashFile.TypeValue {
    public var description: String { rawValue }
}

extension Box.TrashFile.FileVersion.TypeValue {
    public var description: String { rawValue }
}

extension Box.TrashFile.FileVersion {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileVersion = "file_version"
    }
}

extension Box.TrashFile.PathCollection {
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

extension Box.TrashFile.CreatedBy.TypeValue {
    public var description: String { rawValue }
}

extension Box.TrashFile.CreatedBy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Box.TrashFile.ModifiedBy.TypeValue {
    public var description: String { rawValue }
}

extension Box.TrashFile.ModifiedBy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Box.TrashFile.OwnedBy.TypeValue {
    public var description: String { rawValue }
}

extension Box.TrashFile.OwnedBy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Box.TrashFile.Parent.TypeValue {
    public var description: String { rawValue }
}

extension Box.TrashFile.Parent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case folder
    }
}

extension Box.TrashFile.ItemStatus {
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

extension Box.TrashFile {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case file
    }
}

extension Box.TrashFile {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileVersion: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.TrashFile.FileVersion.TypeValue
        public var sha1: String?

        public init(id: String, sha1: String? = nil) {
            self.id = id
            self.sha1 = sha1
            self.type = .fileVersion
        }

        private init(id: String, type: Box.TrashFile.FileVersion.TypeValue, sha1: String?) {
            self.id = id
            self.type = type
            self.sha1 = sha1
        }
    }
}

extension Box.TrashFile {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PathCollection: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64
        public var entries: [Box.TrashFile.PathCollection.Entries]

        public init(totalCount: Int64, entries: [Box.TrashFile.PathCollection.Entries]) {
            self.totalCount = totalCount
            self.entries = entries
        }
    }
}

extension Box.TrashFile {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatedBy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.TrashFile.CreatedBy.TypeValue
        public var name: String?
        public var login: Coder::Coder.Text<Email::Email.Address>?

        public init(id: String, name: String? = nil, login: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.id = id
            self.name = name
            self.login = login
            self.type = .user
        }

        private init(id: String, type: Box.TrashFile.CreatedBy.TypeValue, name: String?, login: Coder::Coder.Text<Email::Email.Address>?) {
            self.id = id
            self.type = type
            self.name = name
            self.login = login
        }
    }
}

extension Box.TrashFile {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModifiedBy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.TrashFile.ModifiedBy.TypeValue
        public var name: String?
        public var login: Coder::Coder.Text<Email::Email.Address>?

        public init(id: String, name: String? = nil, login: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.id = id
            self.name = name
            self.login = login
            self.type = .user
        }

        private init(id: String, type: Box.TrashFile.ModifiedBy.TypeValue, name: String?, login: Coder::Coder.Text<Email::Email.Address>?) {
            self.id = id
            self.type = type
            self.name = name
            self.login = login
        }
    }
}

extension Box.TrashFile {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OwnedBy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.TrashFile.OwnedBy.TypeValue
        public var name: String?
        public var login: Coder::Coder.Text<Email::Email.Address>?

        public init(id: String, name: String? = nil, login: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.id = id
            self.name = name
            self.login = login
            self.type = .user
        }

        private init(id: String, type: Box.TrashFile.OwnedBy.TypeValue, name: String?, login: Coder::Coder.Text<Email::Email.Address>?) {
            self.id = id
            self.type = type
            self.name = name
            self.login = login
        }
    }
}

extension Box.TrashFile {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parent: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.TrashFile.Parent.TypeValue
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

        private init(id: String, type: Box.TrashFile.Parent.TypeValue, etag: String?, sequenceId: String?, name: String?) {
            self.id = id
            self.type = type
            self.etag = etag
            self.sequenceId = sequenceId
            self.name = name
        }
    }
}

extension Box.TrashFile {
    public enum ItemStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case trashed
        case deleted
        case other(String)
    }
}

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
    public struct TrashFolderRestored: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var etag: String?
        public var type: String?
        public var sequenceId: String?
        public var name: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var size: Int64?
        public var pathCollection: Box.TrashFolderRestored.PathCollection?
        public var createdBy: Box.TrashFolderRestored.CreatedBy?
        public var modifiedBy: Box.TrashFolderRestored.ModifiedBy?
        public var trashedAt: String?
        public var purgedAt: String?
        public var contentCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var contentModifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var ownedBy: Box.TrashFolderRestored.OwnedBy?
        public var sharedLink: String?
        public var folderUploadEmail: String?
        public var parent: Box.TrashFolderRestored.Parent?
        public var itemStatus: Box.TrashFolderRestored.ItemStatus?

        public init(
            id: String? = nil,
            etag: String? = nil,
            type: String? = nil,
            sequenceId: String? = nil,
            name: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            size: Int64? = nil,
            pathCollection: Box.TrashFolderRestored.PathCollection? = nil,
            createdBy: Box.TrashFolderRestored.CreatedBy? = nil,
            modifiedBy: Box.TrashFolderRestored.ModifiedBy? = nil,
            trashedAt: String? = nil,
            purgedAt: String? = nil,
            contentCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            contentModifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            ownedBy: Box.TrashFolderRestored.OwnedBy? = nil,
            sharedLink: String? = nil,
            folderUploadEmail: String? = nil,
            parent: Box.TrashFolderRestored.Parent? = nil,
            itemStatus: Box.TrashFolderRestored.ItemStatus? = nil
        ) {
            self.id = id
            self.etag = etag
            self.type = type
            self.sequenceId = sequenceId
            self.name = name
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
            self.description = description
            self.size = size
            self.pathCollection = pathCollection
            self.createdBy = createdBy
            self.modifiedBy = modifiedBy
            self.trashedAt = trashedAt
            self.purgedAt = purgedAt
            self.contentCreatedAt = contentCreatedAt
            self.contentModifiedAt = contentModifiedAt
            self.ownedBy = ownedBy
            self.sharedLink = sharedLink
            self.folderUploadEmail = folderUploadEmail
            self.parent = parent
            self.itemStatus = itemStatus
        }
    }
}

extension Box.TrashFolderRestored.CreatedBy.TypeValue {
    public var description: String { rawValue }
}

extension Box.TrashFolderRestored.CreatedBy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Box.TrashFolderRestored.ModifiedBy.TypeValue {
    public var description: String { rawValue }
}

extension Box.TrashFolderRestored.ModifiedBy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Box.TrashFolderRestored.OwnedBy.TypeValue {
    public var description: String { rawValue }
}

extension Box.TrashFolderRestored.OwnedBy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Box.TrashFolderRestored.Parent.TypeValue {
    public var description: String { rawValue }
}

extension Box.TrashFolderRestored.Parent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case folder
    }
}

extension Box.TrashFolderRestored.ItemStatus {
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

extension Box.TrashFolderRestored {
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

extension Box.TrashFolderRestored {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatedBy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.TrashFolderRestored.CreatedBy.TypeValue
        public var name: String?
        public var login: Coder::Coder.Text<Email::Email.Address>?

        public init(id: String, name: String? = nil, login: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.id = id
            self.name = name
            self.login = login
            self.type = .user
        }

        private init(id: String, type: Box.TrashFolderRestored.CreatedBy.TypeValue, name: String?, login: Coder::Coder.Text<Email::Email.Address>?) {
            self.id = id
            self.type = type
            self.name = name
            self.login = login
        }
    }
}

extension Box.TrashFolderRestored {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModifiedBy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.TrashFolderRestored.ModifiedBy.TypeValue
        public var name: String?
        public var login: Coder::Coder.Text<Email::Email.Address>?

        public init(id: String, name: String? = nil, login: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.id = id
            self.name = name
            self.login = login
            self.type = .user
        }

        private init(id: String, type: Box.TrashFolderRestored.ModifiedBy.TypeValue, name: String?, login: Coder::Coder.Text<Email::Email.Address>?) {
            self.id = id
            self.type = type
            self.name = name
            self.login = login
        }
    }
}

extension Box.TrashFolderRestored {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OwnedBy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.TrashFolderRestored.OwnedBy.TypeValue
        public var name: String?
        public var login: Coder::Coder.Text<Email::Email.Address>?

        public init(id: String, name: String? = nil, login: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.id = id
            self.name = name
            self.login = login
            self.type = .user
        }

        private init(id: String, type: Box.TrashFolderRestored.OwnedBy.TypeValue, name: String?, login: Coder::Coder.Text<Email::Email.Address>?) {
            self.id = id
            self.type = type
            self.name = name
            self.login = login
        }
    }
}

extension Box.TrashFolderRestored {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parent: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.TrashFolderRestored.Parent.TypeValue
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

        private init(id: String, type: Box.TrashFolderRestored.Parent.TypeValue, etag: String?, sequenceId: String?, name: String?) {
            self.id = id
            self.type = type
            self.etag = etag
            self.sequenceId = sequenceId
            self.name = name
        }
    }
}

extension Box.TrashFolderRestored {
    public enum ItemStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case trashed
        case deleted
        case other(String)
    }
}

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
    public struct Folder: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.Folder.TypeValue
        public var etag: String?
        public var sequenceId: String?
        public var name: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var size: Int64?
        public var pathCollection: Box.Folder.PathCollection?
        public var createdBy: Box.Folder.CreatedBy?
        public var modifiedBy: Box.Folder.ModifiedBy?
        public var trashedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var purgedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var contentCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var contentModifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var ownedBy: Box.Folder.OwnedBy?
        public var sharedLink: Box.Folder.SharedLink?
        public var folderUploadEmail: Box.Folder.FolderUploadEmail?
        public var parent: Box.Folder.Parent?
        public var itemStatus: Box.Folder.ItemStatus?
        public var itemCollection: Box.Folder.ItemCollection?

        public init(
            id: String,
            etag: String? = nil,
            sequenceId: String? = nil,
            name: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            size: Int64? = nil,
            pathCollection: Box.Folder.PathCollection? = nil,
            createdBy: Box.Folder.CreatedBy? = nil,
            modifiedBy: Box.Folder.ModifiedBy? = nil,
            trashedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            purgedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            contentCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            contentModifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            ownedBy: Box.Folder.OwnedBy? = nil,
            sharedLink: Box.Folder.SharedLink? = nil,
            folderUploadEmail: Box.Folder.FolderUploadEmail? = nil,
            parent: Box.Folder.Parent? = nil,
            itemStatus: Box.Folder.ItemStatus? = nil,
            itemCollection: Box.Folder.ItemCollection? = nil
        ) {
            self.id = id
            self.etag = etag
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
            self.itemCollection = itemCollection
            self.type = .folder
        }

        private init(
            id: String,
            type: Box.Folder.TypeValue,
            etag: String?,
            sequenceId: String?,
            name: String?,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            description: String?,
            size: Int64?,
            pathCollection: Box.Folder.PathCollection?,
            createdBy: Box.Folder.CreatedBy?,
            modifiedBy: Box.Folder.ModifiedBy?,
            trashedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            purgedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            contentCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            contentModifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            ownedBy: Box.Folder.OwnedBy?,
            sharedLink: Box.Folder.SharedLink?,
            folderUploadEmail: Box.Folder.FolderUploadEmail?,
            parent: Box.Folder.Parent?,
            itemStatus: Box.Folder.ItemStatus?,
            itemCollection: Box.Folder.ItemCollection?
        ) {
            self.id = id
            self.type = type
            self.etag = etag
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
            self.itemCollection = itemCollection
        }
    }
}

extension Box.Folder.TypeValue {
    public var description: String { rawValue }
}

extension Box.Folder.CreatedBy.TypeValue {
    public var description: String { rawValue }
}

extension Box.Folder.CreatedBy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Box.Folder.ModifiedBy.TypeValue {
    public var description: String { rawValue }
}

extension Box.Folder.ModifiedBy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Box.Folder.OwnedBy.TypeValue {
    public var description: String { rawValue }
}

extension Box.Folder.OwnedBy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Box.Folder.SharedLink.Access {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "open": .open
            case "company": .company
            case "collaborators": .collaborators
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .open: "open"
        case .company: "company"
        case .collaborators: "collaborators"
        case .other(let value): value
        }
    }
}

extension Box.Folder.SharedLink.EffectiveAccess {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "open": .open
            case "company": .company
            case "collaborators": .collaborators
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .open: "open"
        case .company: "company"
        case .collaborators: "collaborators"
        case .other(let value): value
        }
    }
}

extension Box.Folder.SharedLink.EffectivePermission {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "can_edit": .canEdit
            case "can_download": .canDownload
            case "can_preview": .canPreview
            case "no_access": .noAccess
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .canEdit: "can_edit"
        case .canDownload: "can_download"
        case .canPreview: "can_preview"
        case .noAccess: "no_access"
        case .other(let value): value
        }
    }
}

extension Box.Folder.SharedLink {
    public enum Access: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case company
        case collaborators
        case other(String)
    }
}

extension Box.Folder.SharedLink {
    public enum EffectiveAccess: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case company
        case collaborators
        case other(String)
    }
}

extension Box.Folder.SharedLink {
    public enum EffectivePermission: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case canEdit
        case canDownload
        case canPreview
        case noAccess
        case other(String)
    }
}

extension Box.Folder.SharedLink {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Permissions: Hashable, Sendable, JSON.Coded {
        public var canDownload: Bool
        public var canPreview: Bool
        public var canEdit: Bool

        public init(canDownload: Bool, canPreview: Bool, canEdit: Bool) {
            self.canDownload = canDownload
            self.canPreview = canPreview
            self.canEdit = canEdit
        }
    }
}

extension Box.Folder.SharedLink {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OneTimePasscode: Hashable, Sendable, JSON.Coded {
        public var mode: String
        public var allowlist: [Box.SharedLinkOtpAllowlistEntry]?

        public init(mode: String, allowlist: [Box.SharedLinkOtpAllowlistEntry]? = nil) {
            self.mode = mode
            self.allowlist = allowlist
        }
    }
}

extension Box.Folder.FolderUploadEmail.Access {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "open": .open
            case "collaborators": .collaborators
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .open: "open"
        case .collaborators: "collaborators"
        case .other(let value): value
        }
    }
}

extension Box.Folder.FolderUploadEmail {
    public enum Access: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case collaborators
        case other(String)
    }
}

extension Box.Folder.Parent.TypeValue {
    public var description: String { rawValue }
}

extension Box.Folder.Parent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case folder
    }
}

extension Box.Folder.ItemStatus {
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

extension Box.Folder.ItemCollection.Order.Direction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ASC": .asc
            case "DESC": .desc
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .asc: "ASC"
        case .desc: "DESC"
        case .other(let value): value
        }
    }
}

extension Box.Folder.ItemCollection.Order {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}

extension Box.Folder.ItemCollection {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Order: Hashable, Sendable, JSON.Coded {
        public var by: String?
        public var direction: Box.Folder.ItemCollection.Order.Direction?

        public init(by: String? = nil, direction: Box.Folder.ItemCollection.Order.Direction? = nil) {
            self.by = by
            self.direction = direction
        }
    }
}

extension Box.Folder {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case folder
    }
}

extension Box.Folder {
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

extension Box.Folder {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatedBy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.Folder.CreatedBy.TypeValue
        public var name: String?
        public var login: Coder::Coder.Text<Email::Email.Address>?

        public init(id: String, name: String? = nil, login: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.id = id
            self.name = name
            self.login = login
            self.type = .user
        }

        private init(id: String, type: Box.Folder.CreatedBy.TypeValue, name: String?, login: Coder::Coder.Text<Email::Email.Address>?) {
            self.id = id
            self.type = type
            self.name = name
            self.login = login
        }
    }
}

extension Box.Folder {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModifiedBy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.Folder.ModifiedBy.TypeValue
        public var name: String?
        public var login: Coder::Coder.Text<Email::Email.Address>?

        public init(id: String, name: String? = nil, login: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.id = id
            self.name = name
            self.login = login
            self.type = .user
        }

        private init(id: String, type: Box.Folder.ModifiedBy.TypeValue, name: String?, login: Coder::Coder.Text<Email::Email.Address>?) {
            self.id = id
            self.type = type
            self.name = name
            self.login = login
        }
    }
}

extension Box.Folder {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OwnedBy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.Folder.OwnedBy.TypeValue
        public var name: String?
        public var login: Coder::Coder.Text<Email::Email.Address>?

        public init(id: String, name: String? = nil, login: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.id = id
            self.name = name
            self.login = login
            self.type = .user
        }

        private init(id: String, type: Box.Folder.OwnedBy.TypeValue, name: String?, login: Coder::Coder.Text<Email::Email.Address>?) {
            self.id = id
            self.type = type
            self.name = name
            self.login = login
        }
    }
}

extension Box.Folder {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharedLink: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var access: Box.Folder.SharedLink.Access
        public var effectiveAccess: Box.Folder.SharedLink.EffectiveAccess
        public var effectivePermission: Box.Folder.SharedLink.EffectivePermission
        public var isPasswordEnabled: Bool
        public var downloadCount: Int64
        public var previewCount: Int64
        public var oneTimePasscode: Box.Folder.SharedLink.OneTimePasscode
        public var downloadUrl: String?
        public var vanityUrl: String?
        public var vanityName: String?
        public var unsharedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var permissions: Box.Folder.SharedLink.Permissions?

        public init(
            url: String,
            access: Box.Folder.SharedLink.Access,
            effectiveAccess: Box.Folder.SharedLink.EffectiveAccess,
            effectivePermission: Box.Folder.SharedLink.EffectivePermission,
            isPasswordEnabled: Bool,
            downloadCount: Int64,
            previewCount: Int64,
            oneTimePasscode: Box.Folder.SharedLink.OneTimePasscode,
            downloadUrl: String? = nil,
            vanityUrl: String? = nil,
            vanityName: String? = nil,
            unsharedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            permissions: Box.Folder.SharedLink.Permissions? = nil
        ) {
            self.url = url
            self.access = access
            self.effectiveAccess = effectiveAccess
            self.effectivePermission = effectivePermission
            self.isPasswordEnabled = isPasswordEnabled
            self.downloadCount = downloadCount
            self.previewCount = previewCount
            self.oneTimePasscode = oneTimePasscode
            self.downloadUrl = downloadUrl
            self.vanityUrl = vanityUrl
            self.vanityName = vanityName
            self.unsharedAt = unsharedAt
            self.permissions = permissions
        }
    }
}

extension Box.Folder {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FolderUploadEmail: Hashable, Sendable, JSON.Coded {
        public var access: Box.Folder.FolderUploadEmail.Access?
        public var email: Coder::Coder.Text<Email::Email.Address>?

        public init(access: Box.Folder.FolderUploadEmail.Access? = nil, email: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.access = access
            self.email = email
        }
    }
}

extension Box.Folder {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parent: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.Folder.Parent.TypeValue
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

        private init(id: String, type: Box.Folder.Parent.TypeValue, etag: String?, sequenceId: String?, name: String?) {
            self.id = id
            self.type = type
            self.etag = etag
            self.sequenceId = sequenceId
            self.name = name
        }
    }
}

extension Box.Folder {
    public enum ItemStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case trashed
        case deleted
        case other(String)
    }
}

extension Box.Folder {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemCollection: Hashable, Sendable, JSON.Coded {
        public var limit: Int64?
        public var nextMarker: String?
        public var prevMarker: String?
        public var totalCount: Int64?
        public var offset: Int64?
        public var order: [Box.Folder.ItemCollection.Order]?
        public var entries: [Box.Item]?

        public init(
            limit: Int64? = nil,
            nextMarker: String? = nil,
            prevMarker: String? = nil,
            totalCount: Int64? = nil,
            offset: Int64? = nil,
            order: [Box.Folder.ItemCollection.Order]? = nil,
            entries: [Box.Item]? = nil
        ) {
            self.limit = limit
            self.nextMarker = nextMarker
            self.prevMarker = prevMarker
            self.totalCount = totalCount
            self.offset = offset
            self.order = order
            self.entries = entries
        }
    }
}

public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebLink: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.WebLink.TypeValue
        public var etag: String?
        public var url: String?
        public var sequenceId: String?
        public var name: String?
        public var parent: Box.FolderMini?
        public var description: String?
        public var pathCollection: Box.WebLink.PathCollection?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var trashedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var purgedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdBy: Box.UserMini?
        public var modifiedBy: Box.UserMini?
        public var ownedBy: Box.UserMini?
        public var sharedLink: Box.WebLink.SharedLink?
        public var itemStatus: Box.WebLink.ItemStatus?
        public var collections: [Box.Collection]?
        public var allowedSharedLinkAccessLevels: [Box.WebLink.AllowedSharedLinkAccessLevels]?

        @inline(never)
        public init(
            id: String,
            etag: String? = nil,
            url: String? = nil,
            sequenceId: String? = nil,
            name: String? = nil,
            parent: Box.FolderMini? = nil,
            description: String? = nil,
            pathCollection: Box.WebLink.PathCollection? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            trashedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            purgedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBy: Box.UserMini? = nil,
            modifiedBy: Box.UserMini? = nil,
            ownedBy: Box.UserMini? = nil,
            sharedLink: Box.WebLink.SharedLink? = nil,
            itemStatus: Box.WebLink.ItemStatus? = nil,
            collections: [Box.Collection]? = nil,
            allowedSharedLinkAccessLevels: [Box.WebLink.AllowedSharedLinkAccessLevels]? = nil
        ) {
            self.id = id
            self.etag = etag
            self.url = url
            self.sequenceId = sequenceId
            self.name = name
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
            self.collections = collections
            self.allowedSharedLinkAccessLevels = allowedSharedLinkAccessLevels
            self.type = .webLink
        }

        private init(
            id: String,
            type: Box.WebLink.TypeValue,
            etag: String?,
            url: String?,
            sequenceId: String?,
            name: String?,
            parent: Box.FolderMini?,
            description: String?,
            pathCollection: Box.WebLink.PathCollection?,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            trashedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            purgedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            createdBy: Box.UserMini?,
            modifiedBy: Box.UserMini?,
            ownedBy: Box.UserMini?,
            sharedLink: Box.WebLink.SharedLink?,
            itemStatus: Box.WebLink.ItemStatus?,
            collections: [Box.Collection]?,
            allowedSharedLinkAccessLevels: [Box.WebLink.AllowedSharedLinkAccessLevels]?
        ) {
            self.id = id
            self.type = type
            self.etag = etag
            self.url = url
            self.sequenceId = sequenceId
            self.name = name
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
            self.collections = collections
            self.allowedSharedLinkAccessLevels = allowedSharedLinkAccessLevels
        }
    }
}

extension Box.WebLink.TypeValue {
    public var description: String { rawValue }
}

extension Box.WebLink.SharedLink.Access {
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

extension Box.WebLink.SharedLink.EffectiveAccess {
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

extension Box.WebLink.SharedLink.EffectivePermission {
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

extension Box.WebLink.SharedLink {
    public enum Access: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case company
        case collaborators
        case other(String)
    }
}

extension Box.WebLink.SharedLink {
    public enum EffectiveAccess: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case company
        case collaborators
        case other(String)
    }
}

extension Box.WebLink.SharedLink {
    public enum EffectivePermission: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case canEdit
        case canDownload
        case canPreview
        case noAccess
        case other(String)
    }
}

extension Box.WebLink.SharedLink {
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

extension Box.WebLink.SharedLink {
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

extension Box.WebLink.ItemStatus {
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

extension Box.WebLink.AllowedSharedLinkAccessLevels {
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

extension Box.WebLink {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webLink = "web_link"
    }
}

extension Box.WebLink {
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

extension Box.WebLink {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharedLink: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var access: Box.WebLink.SharedLink.Access
        public var effectiveAccess: Box.WebLink.SharedLink.EffectiveAccess
        public var effectivePermission: Box.WebLink.SharedLink.EffectivePermission
        public var isPasswordEnabled: Bool
        public var downloadCount: Int64
        public var previewCount: Int64
        public var oneTimePasscode: Box.WebLink.SharedLink.OneTimePasscode
        public var downloadUrl: String?
        public var vanityUrl: String?
        public var vanityName: String?
        public var unsharedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var permissions: Box.WebLink.SharedLink.Permissions?

        public init(
            url: String,
            access: Box.WebLink.SharedLink.Access,
            effectiveAccess: Box.WebLink.SharedLink.EffectiveAccess,
            effectivePermission: Box.WebLink.SharedLink.EffectivePermission,
            isPasswordEnabled: Bool,
            downloadCount: Int64,
            previewCount: Int64,
            oneTimePasscode: Box.WebLink.SharedLink.OneTimePasscode,
            downloadUrl: String? = nil,
            vanityUrl: String? = nil,
            vanityName: String? = nil,
            unsharedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            permissions: Box.WebLink.SharedLink.Permissions? = nil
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

extension Box.WebLink {
    public enum ItemStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case trashed
        case deleted
        case other(String)
    }
}

extension Box.WebLink {
    public enum AllowedSharedLinkAccessLevels: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case company
        case collaborators
        case other(String)
    }
}

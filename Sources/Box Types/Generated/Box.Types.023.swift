public import Coder
public import Email
import Email_JSON
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FolderFull: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.FolderFull.TypeValue
        public var etag: String?
        public var sequenceId: String?
        public var name: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var size: Int64?
        public var pathCollection: Box.FolderFull.PathCollection?
        public var createdBy: Box.FolderFull.CreatedBy?
        public var modifiedBy: Box.FolderFull.ModifiedBy?
        public var trashedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var purgedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var contentCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var contentModifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var ownedBy: Box.FolderFull.OwnedBy?
        public var sharedLink: Box.FolderFull.SharedLink?
        public var folderUploadEmail: Box.FolderFull.FolderUploadEmail?
        public var parent: Box.FolderFull.Parent?
        public var itemStatus: Box.FolderFull.ItemStatus?
        public var itemCollection: Box.FolderFull.ItemCollection?
        public var syncState: Box.FolderFull.SyncState?
        public var hasCollaborations: Bool?
        public var permissions: Box.FolderFull.Permissions?
        public var tags: [String]?
        public var canNonOwnersInvite: Bool?
        public var isExternallyOwned: Bool?
        public var metadata: [String: [String: Box.MetadataFull]]?
        public var isCollaborationRestrictedToEnterprise: Bool?
        public var allowedSharedLinkAccessLevels: [Box.FolderFull.AllowedSharedLinkAccessLevels]?
        public var allowedInviteeRoles: [Box.FolderFull.AllowedInviteeRoles]?
        public var watermarkInfo: Box.FolderFull.WatermarkInfo?
        public var isAccessibleViaSharedLink: Bool?
        public var canNonOwnersViewCollaborators: Bool?
        public var classification: Box.FolderFull.Classification?
        public var isAssociatedWithAppItem: Bool?
        public var collections: [Box.Collection]?

        @inline(never)
        public init(
            id: String,
            etag: String? = nil,
            sequenceId: String? = nil,
            name: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            size: Int64? = nil,
            pathCollection: Box.FolderFull.PathCollection? = nil,
            createdBy: Box.FolderFull.CreatedBy? = nil,
            modifiedBy: Box.FolderFull.ModifiedBy? = nil,
            trashedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            purgedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            contentCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            contentModifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            ownedBy: Box.FolderFull.OwnedBy? = nil,
            sharedLink: Box.FolderFull.SharedLink? = nil,
            folderUploadEmail: Box.FolderFull.FolderUploadEmail? = nil,
            parent: Box.FolderFull.Parent? = nil,
            itemStatus: Box.FolderFull.ItemStatus? = nil,
            itemCollection: Box.FolderFull.ItemCollection? = nil,
            syncState: Box.FolderFull.SyncState? = nil,
            hasCollaborations: Bool? = nil,
            permissions: Box.FolderFull.Permissions? = nil,
            tags: [String]? = nil,
            canNonOwnersInvite: Bool? = nil,
            isExternallyOwned: Bool? = nil,
            metadata: [String: [String: Box.MetadataFull]]? = nil,
            isCollaborationRestrictedToEnterprise: Bool? = nil,
            allowedSharedLinkAccessLevels: [Box.FolderFull.AllowedSharedLinkAccessLevels]? = nil,
            allowedInviteeRoles: [Box.FolderFull.AllowedInviteeRoles]? = nil,
            watermarkInfo: Box.FolderFull.WatermarkInfo? = nil,
            isAccessibleViaSharedLink: Bool? = nil,
            canNonOwnersViewCollaborators: Bool? = nil,
            classification: Box.FolderFull.Classification? = nil,
            isAssociatedWithAppItem: Bool? = nil,
            collections: [Box.Collection]? = nil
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
            self.syncState = syncState
            self.hasCollaborations = hasCollaborations
            self.permissions = permissions
            self.tags = tags
            self.canNonOwnersInvite = canNonOwnersInvite
            self.isExternallyOwned = isExternallyOwned
            self.metadata = metadata
            self.isCollaborationRestrictedToEnterprise = isCollaborationRestrictedToEnterprise
            self.allowedSharedLinkAccessLevels = allowedSharedLinkAccessLevels
            self.allowedInviteeRoles = allowedInviteeRoles
            self.watermarkInfo = watermarkInfo
            self.isAccessibleViaSharedLink = isAccessibleViaSharedLink
            self.canNonOwnersViewCollaborators = canNonOwnersViewCollaborators
            self.classification = classification
            self.isAssociatedWithAppItem = isAssociatedWithAppItem
            self.collections = collections
            self.type = .folder
        }

        private init(
            id: String,
            type: Box.FolderFull.TypeValue,
            etag: String?,
            sequenceId: String?,
            name: String?,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            description: String?,
            size: Int64?,
            pathCollection: Box.FolderFull.PathCollection?,
            createdBy: Box.FolderFull.CreatedBy?,
            modifiedBy: Box.FolderFull.ModifiedBy?,
            trashedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            purgedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            contentCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            contentModifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            ownedBy: Box.FolderFull.OwnedBy?,
            sharedLink: Box.FolderFull.SharedLink?,
            folderUploadEmail: Box.FolderFull.FolderUploadEmail?,
            parent: Box.FolderFull.Parent?,
            itemStatus: Box.FolderFull.ItemStatus?,
            itemCollection: Box.FolderFull.ItemCollection?,
            syncState: Box.FolderFull.SyncState?,
            hasCollaborations: Bool?,
            permissions: Box.FolderFull.Permissions?,
            tags: [String]?,
            canNonOwnersInvite: Bool?,
            isExternallyOwned: Bool?,
            metadata: [String: [String: Box.MetadataFull]]?,
            isCollaborationRestrictedToEnterprise: Bool?,
            allowedSharedLinkAccessLevels: [Box.FolderFull.AllowedSharedLinkAccessLevels]?,
            allowedInviteeRoles: [Box.FolderFull.AllowedInviteeRoles]?,
            watermarkInfo: Box.FolderFull.WatermarkInfo?,
            isAccessibleViaSharedLink: Bool?,
            canNonOwnersViewCollaborators: Bool?,
            classification: Box.FolderFull.Classification?,
            isAssociatedWithAppItem: Bool?,
            collections: [Box.Collection]?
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
            self.syncState = syncState
            self.hasCollaborations = hasCollaborations
            self.permissions = permissions
            self.tags = tags
            self.canNonOwnersInvite = canNonOwnersInvite
            self.isExternallyOwned = isExternallyOwned
            self.metadata = metadata
            self.isCollaborationRestrictedToEnterprise = isCollaborationRestrictedToEnterprise
            self.allowedSharedLinkAccessLevels = allowedSharedLinkAccessLevels
            self.allowedInviteeRoles = allowedInviteeRoles
            self.watermarkInfo = watermarkInfo
            self.isAccessibleViaSharedLink = isAccessibleViaSharedLink
            self.canNonOwnersViewCollaborators = canNonOwnersViewCollaborators
            self.classification = classification
            self.isAssociatedWithAppItem = isAssociatedWithAppItem
            self.collections = collections
        }
    }
}

extension Box.FolderFull.TypeValue {
    public var description: String { rawValue }
}

extension Box.FolderFull.CreatedBy.TypeValue {
    public var description: String { rawValue }
}

extension Box.FolderFull.CreatedBy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Box.FolderFull.ModifiedBy.TypeValue {
    public var description: String { rawValue }
}

extension Box.FolderFull.ModifiedBy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Box.FolderFull.OwnedBy.TypeValue {
    public var description: String { rawValue }
}

extension Box.FolderFull.OwnedBy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Box.FolderFull.SharedLink.Access {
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

extension Box.FolderFull.SharedLink.EffectiveAccess {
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

extension Box.FolderFull.SharedLink.EffectivePermission {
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

extension Box.FolderFull.SharedLink {
    public enum Access: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case company
        case collaborators
        case other(String)
    }
}

extension Box.FolderFull.SharedLink {
    public enum EffectiveAccess: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case company
        case collaborators
        case other(String)
    }
}

extension Box.FolderFull.SharedLink {
    public enum EffectivePermission: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case canEdit
        case canDownload
        case canPreview
        case noAccess
        case other(String)
    }
}

extension Box.FolderFull.SharedLink {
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

extension Box.FolderFull.SharedLink {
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

extension Box.FolderFull.FolderUploadEmail.Access {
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

extension Box.FolderFull.FolderUploadEmail {
    public enum Access: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case collaborators
        case other(String)
    }
}

extension Box.FolderFull.Parent.TypeValue {
    public var description: String { rawValue }
}

extension Box.FolderFull.Parent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case folder
    }
}

extension Box.FolderFull.ItemStatus {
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

extension Box.FolderFull.ItemCollection.Order.Direction {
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

extension Box.FolderFull.ItemCollection.Order {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}

extension Box.FolderFull.ItemCollection {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Order: Hashable, Sendable, JSON.Coded {
        public var by: String?
        public var direction: Box.FolderFull.ItemCollection.Order.Direction?

        public init(by: String? = nil, direction: Box.FolderFull.ItemCollection.Order.Direction? = nil) {
            self.by = by
            self.direction = direction
        }
    }
}

extension Box.FolderFull.SyncState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "synced": .synced
            case "not_synced": .notSynced
            case "partially_synced": .partiallySynced
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .synced: "synced"
        case .notSynced: "not_synced"
        case .partiallySynced: "partially_synced"
        case .other(let value): value
        }
    }
}

extension Box.FolderFull.AllowedSharedLinkAccessLevels {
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

extension Box.FolderFull.AllowedInviteeRoles {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "editor": .editor
            case "viewer": .viewer
            case "previewer": .previewer
            case "uploader": .uploader
            case "previewer uploader": .previewerUploader
            case "viewer uploader": .viewerUploader
            case "co-owner": .coOwner
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .editor: "editor"
        case .viewer: "viewer"
        case .previewer: "previewer"
        case .uploader: "uploader"
        case .previewerUploader: "previewer uploader"
        case .viewerUploader: "viewer uploader"
        case .coOwner: "co-owner"
        case .other(let value): value
        }
    }
}

extension Box.FolderFull {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case folder
    }
}

extension Box.FolderFull {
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

extension Box.FolderFull {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatedBy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.FolderFull.CreatedBy.TypeValue
        public var name: String?
        public var login: Coder::Coder.Text<Email::Email.Address>?

        public init(id: String, name: String? = nil, login: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.id = id
            self.name = name
            self.login = login
            self.type = .user
        }

        private init(id: String, type: Box.FolderFull.CreatedBy.TypeValue, name: String?, login: Coder::Coder.Text<Email::Email.Address>?) {
            self.id = id
            self.type = type
            self.name = name
            self.login = login
        }
    }
}

extension Box.FolderFull {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModifiedBy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.FolderFull.ModifiedBy.TypeValue
        public var name: String?
        public var login: Coder::Coder.Text<Email::Email.Address>?

        public init(id: String, name: String? = nil, login: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.id = id
            self.name = name
            self.login = login
            self.type = .user
        }

        private init(id: String, type: Box.FolderFull.ModifiedBy.TypeValue, name: String?, login: Coder::Coder.Text<Email::Email.Address>?) {
            self.id = id
            self.type = type
            self.name = name
            self.login = login
        }
    }
}

extension Box.FolderFull {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OwnedBy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.FolderFull.OwnedBy.TypeValue
        public var name: String?
        public var login: Coder::Coder.Text<Email::Email.Address>?

        public init(id: String, name: String? = nil, login: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.id = id
            self.name = name
            self.login = login
            self.type = .user
        }

        private init(id: String, type: Box.FolderFull.OwnedBy.TypeValue, name: String?, login: Coder::Coder.Text<Email::Email.Address>?) {
            self.id = id
            self.type = type
            self.name = name
            self.login = login
        }
    }
}

extension Box.FolderFull {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharedLink: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var access: Box.FolderFull.SharedLink.Access
        public var effectiveAccess: Box.FolderFull.SharedLink.EffectiveAccess
        public var effectivePermission: Box.FolderFull.SharedLink.EffectivePermission
        public var isPasswordEnabled: Bool
        public var downloadCount: Int64
        public var previewCount: Int64
        public var oneTimePasscode: Box.FolderFull.SharedLink.OneTimePasscode
        public var downloadUrl: String?
        public var vanityUrl: String?
        public var vanityName: String?
        public var unsharedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var permissions: Box.FolderFull.SharedLink.Permissions?

        public init(
            url: String,
            access: Box.FolderFull.SharedLink.Access,
            effectiveAccess: Box.FolderFull.SharedLink.EffectiveAccess,
            effectivePermission: Box.FolderFull.SharedLink.EffectivePermission,
            isPasswordEnabled: Bool,
            downloadCount: Int64,
            previewCount: Int64,
            oneTimePasscode: Box.FolderFull.SharedLink.OneTimePasscode,
            downloadUrl: String? = nil,
            vanityUrl: String? = nil,
            vanityName: String? = nil,
            unsharedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            permissions: Box.FolderFull.SharedLink.Permissions? = nil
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

extension Box.FolderFull {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FolderUploadEmail: Hashable, Sendable, JSON.Coded {
        public var access: Box.FolderFull.FolderUploadEmail.Access?
        public var email: Coder::Coder.Text<Email::Email.Address>?

        public init(access: Box.FolderFull.FolderUploadEmail.Access? = nil, email: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.access = access
            self.email = email
        }
    }
}

extension Box.FolderFull {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parent: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.FolderFull.Parent.TypeValue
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

        private init(id: String, type: Box.FolderFull.Parent.TypeValue, etag: String?, sequenceId: String?, name: String?) {
            self.id = id
            self.type = type
            self.etag = etag
            self.sequenceId = sequenceId
            self.name = name
        }
    }
}

extension Box.FolderFull {
    public enum ItemStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case trashed
        case deleted
        case other(String)
    }
}

extension Box.FolderFull {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemCollection: Hashable, Sendable, JSON.Coded {
        public var limit: Int64?
        public var nextMarker: String?
        public var prevMarker: String?
        public var totalCount: Int64?
        public var offset: Int64?
        public var order: [Box.FolderFull.ItemCollection.Order]?
        public var entries: [Box.Item]?

        public init(
            limit: Int64? = nil,
            nextMarker: String? = nil,
            prevMarker: String? = nil,
            totalCount: Int64? = nil,
            offset: Int64? = nil,
            order: [Box.FolderFull.ItemCollection.Order]? = nil,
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

extension Box.FolderFull {
    public enum SyncState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case synced
        case notSynced
        case partiallySynced
        case other(String)
    }
}

extension Box.FolderFull {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Permissions: Hashable, Sendable, JSON.Coded {
        public var canDelete: Bool
        public var canDownload: Bool
        public var canInviteCollaborator: Bool
        public var canRename: Bool
        public var canSetShareAccess: Bool
        public var canShare: Bool
        public var canUpload: Bool
        public var canApplyWatermark: Bool?

        public init(canDelete: Bool, canDownload: Bool, canInviteCollaborator: Bool, canRename: Bool, canSetShareAccess: Bool, canShare: Bool, canUpload: Bool, canApplyWatermark: Bool? = nil) {
            self.canDelete = canDelete
            self.canDownload = canDownload
            self.canInviteCollaborator = canInviteCollaborator
            self.canRename = canRename
            self.canSetShareAccess = canSetShareAccess
            self.canShare = canShare
            self.canUpload = canUpload
            self.canApplyWatermark = canApplyWatermark
        }
    }
}

extension Box.FolderFull {
    public enum AllowedSharedLinkAccessLevels: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case company
        case collaborators
        case other(String)
    }
}

extension Box.FolderFull {
    public enum AllowedInviteeRoles: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case editor
        case viewer
        case previewer
        case uploader
        case previewerUploader
        case viewerUploader
        case coOwner
        case other(String)
    }
}

extension Box.FolderFull {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatermarkInfo: Hashable, Sendable, JSON.Coded {
        public var isWatermarked: Bool?
        public var isWatermarkInherited: Bool?
        public var isWatermarkedByAccessPolicy: Bool?

        public init(isWatermarked: Bool? = nil, isWatermarkInherited: Bool? = nil, isWatermarkedByAccessPolicy: Bool? = nil) {
            self.isWatermarked = isWatermarked
            self.isWatermarkInherited = isWatermarkInherited
            self.isWatermarkedByAccessPolicy = isWatermarkedByAccessPolicy
        }
    }
}

extension Box.FolderFull {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Classification: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var definition: String?
        public var color: String?

        public init(name: String? = nil, definition: String? = nil, color: String? = nil) {
            self.name = name
            self.definition = definition
            self.color = color
        }
    }
}

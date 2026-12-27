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
    public struct FileFull: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.FileFull.TypeValue
        public var etag: String?
        public var sequenceId: String?
        public var name: String?
        public var sha1: String?
        public var fileVersion: Box.FileFull.FileVersion?
        public var description: String?
        public var size: Int64?
        public var pathCollection: Box.FileFull.PathCollection?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var trashedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var purgedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var contentCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var contentModifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdBy: Box.FileFull.CreatedBy?
        public var modifiedBy: Box.FileFull.ModifiedBy?
        public var ownedBy: Box.FileFull.OwnedBy?
        public var sharedLink: Box.FileFull.SharedLink?
        public var parent: Box.FileFull.Parent?
        public var itemStatus: Box.FileFull.ItemStatus?
        public var versionNumber: String?
        public var commentCount: Int64?
        public var permissions: Box.FileFull.Permissions?
        public var tags: [JSON]?
        public var lock: Box.FileFull.Lock?
        public var `extension`: String?
        public var isPackage: Bool?
        public var expiringEmbedLink: Box.FileFull.ExpiringEmbedLink?
        public var watermarkInfo: Box.FileFull.WatermarkInfo?
        public var isAccessibleViaSharedLink: Bool?
        public var allowedInviteeRoles: [Box.FileFull.AllowedInviteeRoles]?
        public var isExternallyOwned: Bool?
        public var hasCollaborations: Bool?
        public var metadata: [String: [String: Box.MetadataFull]]?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var representations: Box.FileFull.Representations?
        public var classification: Box.FileFull.Classification?
        public var uploaderDisplayName: String?
        public var dispositionAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var sharedLinkPermissionOptions: [Box.FileFull.SharedLinkPermissionOptions]?
        public var isAssociatedWithAppItem: Bool?
        public var collections: [Box.Collection]?
        public var isDownloadAvailable: Bool?
        public var downloadUrl: String?
        public var authenticatedDownloadUrl: String?
        public var allowedSharedLinkAccessLevels: [Box.FileFull.AllowedSharedLinkAccessLevels]?

        public init(
            id: String,
            etag: String? = nil,
            sequenceId: String? = nil,
            name: String? = nil,
            sha1: String? = nil,
            fileVersion: Box.FileFull.FileVersion? = nil,
            description: String? = nil,
            size: Int64? = nil,
            pathCollection: Box.FileFull.PathCollection? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            trashedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            purgedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            contentCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            contentModifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBy: Box.FileFull.CreatedBy? = nil,
            modifiedBy: Box.FileFull.ModifiedBy? = nil,
            ownedBy: Box.FileFull.OwnedBy? = nil,
            sharedLink: Box.FileFull.SharedLink? = nil,
            parent: Box.FileFull.Parent? = nil,
            itemStatus: Box.FileFull.ItemStatus? = nil,
            versionNumber: String? = nil,
            commentCount: Int64? = nil,
            permissions: Box.FileFull.Permissions? = nil,
            tags: [JSON]? = nil,
            lock: Box.FileFull.Lock? = nil,
            extension: String? = nil,
            isPackage: Bool? = nil,
            expiringEmbedLink: Box.FileFull.ExpiringEmbedLink? = nil,
            watermarkInfo: Box.FileFull.WatermarkInfo? = nil,
            isAccessibleViaSharedLink: Bool? = nil,
            allowedInviteeRoles: [Box.FileFull.AllowedInviteeRoles]? = nil,
            isExternallyOwned: Bool? = nil,
            hasCollaborations: Bool? = nil,
            metadata: [String: [String: Box.MetadataFull]]? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            representations: Box.FileFull.Representations? = nil,
            classification: Box.FileFull.Classification? = nil,
            uploaderDisplayName: String? = nil,
            dispositionAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sharedLinkPermissionOptions: [Box.FileFull.SharedLinkPermissionOptions]? = nil,
            isAssociatedWithAppItem: Bool? = nil,
            collections: [Box.Collection]? = nil,
            isDownloadAvailable: Bool? = nil,
            downloadUrl: String? = nil,
            authenticatedDownloadUrl: String? = nil,
            allowedSharedLinkAccessLevels: [Box.FileFull.AllowedSharedLinkAccessLevels]? = nil
        ) {
            self.id = id
            self.etag = etag
            self.sequenceId = sequenceId
            self.name = name
            self.sha1 = sha1
            self.fileVersion = fileVersion
            self.description = description
            self.size = size
            self.pathCollection = pathCollection
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
            self.trashedAt = trashedAt
            self.purgedAt = purgedAt
            self.contentCreatedAt = contentCreatedAt
            self.contentModifiedAt = contentModifiedAt
            self.createdBy = createdBy
            self.modifiedBy = modifiedBy
            self.ownedBy = ownedBy
            self.sharedLink = sharedLink
            self.parent = parent
            self.itemStatus = itemStatus
            self.versionNumber = versionNumber
            self.commentCount = commentCount
            self.permissions = permissions
            self.tags = tags
            self.lock = lock
            self.`extension` = `extension`
            self.isPackage = isPackage
            self.expiringEmbedLink = expiringEmbedLink
            self.watermarkInfo = watermarkInfo
            self.isAccessibleViaSharedLink = isAccessibleViaSharedLink
            self.allowedInviteeRoles = allowedInviteeRoles
            self.isExternallyOwned = isExternallyOwned
            self.hasCollaborations = hasCollaborations
            self.metadata = metadata
            self.expiresAt = expiresAt
            self.representations = representations
            self.classification = classification
            self.uploaderDisplayName = uploaderDisplayName
            self.dispositionAt = dispositionAt
            self.sharedLinkPermissionOptions = sharedLinkPermissionOptions
            self.isAssociatedWithAppItem = isAssociatedWithAppItem
            self.collections = collections
            self.isDownloadAvailable = isDownloadAvailable
            self.downloadUrl = downloadUrl
            self.authenticatedDownloadUrl = authenticatedDownloadUrl
            self.allowedSharedLinkAccessLevels = allowedSharedLinkAccessLevels
            self.type = .file
        }

        private init(
            id: String,
            type: Box.FileFull.TypeValue,
            etag: String?,
            sequenceId: String?,
            name: String?,
            sha1: String?,
            fileVersion: Box.FileFull.FileVersion?,
            description: String?,
            size: Int64?,
            pathCollection: Box.FileFull.PathCollection?,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            trashedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            purgedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            contentCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            contentModifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            createdBy: Box.FileFull.CreatedBy?,
            modifiedBy: Box.FileFull.ModifiedBy?,
            ownedBy: Box.FileFull.OwnedBy?,
            sharedLink: Box.FileFull.SharedLink?,
            parent: Box.FileFull.Parent?,
            itemStatus: Box.FileFull.ItemStatus?,
            versionNumber: String?,
            commentCount: Int64?,
            permissions: Box.FileFull.Permissions?,
            tags: [JSON]?,
            lock: Box.FileFull.Lock?,
            extension: String?,
            isPackage: Bool?,
            expiringEmbedLink: Box.FileFull.ExpiringEmbedLink?,
            watermarkInfo: Box.FileFull.WatermarkInfo?,
            isAccessibleViaSharedLink: Bool?,
            allowedInviteeRoles: [Box.FileFull.AllowedInviteeRoles]?,
            isExternallyOwned: Bool?,
            hasCollaborations: Bool?,
            metadata: [String: [String: Box.MetadataFull]]?,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            representations: Box.FileFull.Representations?,
            classification: Box.FileFull.Classification?,
            uploaderDisplayName: String?,
            dispositionAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            sharedLinkPermissionOptions: [Box.FileFull.SharedLinkPermissionOptions]?,
            isAssociatedWithAppItem: Bool?,
            collections: [Box.Collection]?,
            isDownloadAvailable: Bool?,
            downloadUrl: String?,
            authenticatedDownloadUrl: String?,
            allowedSharedLinkAccessLevels: [Box.FileFull.AllowedSharedLinkAccessLevels]?
        ) {
            self.id = id
            self.type = type
            self.etag = etag
            self.sequenceId = sequenceId
            self.name = name
            self.sha1 = sha1
            self.fileVersion = fileVersion
            self.description = description
            self.size = size
            self.pathCollection = pathCollection
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
            self.trashedAt = trashedAt
            self.purgedAt = purgedAt
            self.contentCreatedAt = contentCreatedAt
            self.contentModifiedAt = contentModifiedAt
            self.createdBy = createdBy
            self.modifiedBy = modifiedBy
            self.ownedBy = ownedBy
            self.sharedLink = sharedLink
            self.parent = parent
            self.itemStatus = itemStatus
            self.versionNumber = versionNumber
            self.commentCount = commentCount
            self.permissions = permissions
            self.tags = tags
            self.lock = lock
            self.`extension` = `extension`
            self.isPackage = isPackage
            self.expiringEmbedLink = expiringEmbedLink
            self.watermarkInfo = watermarkInfo
            self.isAccessibleViaSharedLink = isAccessibleViaSharedLink
            self.allowedInviteeRoles = allowedInviteeRoles
            self.isExternallyOwned = isExternallyOwned
            self.hasCollaborations = hasCollaborations
            self.metadata = metadata
            self.expiresAt = expiresAt
            self.representations = representations
            self.classification = classification
            self.uploaderDisplayName = uploaderDisplayName
            self.dispositionAt = dispositionAt
            self.sharedLinkPermissionOptions = sharedLinkPermissionOptions
            self.isAssociatedWithAppItem = isAssociatedWithAppItem
            self.collections = collections
            self.isDownloadAvailable = isDownloadAvailable
            self.downloadUrl = downloadUrl
            self.authenticatedDownloadUrl = authenticatedDownloadUrl
            self.allowedSharedLinkAccessLevels = allowedSharedLinkAccessLevels
        }
    }
}

extension Box.FileFull.TypeValue {
    public var description: String { rawValue }
}

extension Box.FileFull.FileVersion.TypeValue {
    public var description: String { rawValue }
}

extension Box.FileFull.FileVersion {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileVersion = "file_version"
    }
}

extension Box.FileFull.CreatedBy.TypeValue {
    public var description: String { rawValue }
}

extension Box.FileFull.CreatedBy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Box.FileFull.ModifiedBy.TypeValue {
    public var description: String { rawValue }
}

extension Box.FileFull.ModifiedBy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Box.FileFull.OwnedBy.TypeValue {
    public var description: String { rawValue }
}

extension Box.FileFull.OwnedBy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Box.FileFull.SharedLink.Access {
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

extension Box.FileFull.SharedLink.EffectiveAccess {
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

extension Box.FileFull.SharedLink.EffectivePermission {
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

extension Box.FileFull.SharedLink {
    public enum Access: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case company
        case collaborators
        case other(String)
    }
}

extension Box.FileFull.SharedLink {
    public enum EffectiveAccess: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case company
        case collaborators
        case other(String)
    }
}

extension Box.FileFull.SharedLink {
    public enum EffectivePermission: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case canEdit
        case canDownload
        case canPreview
        case noAccess
        case other(String)
    }
}

extension Box.FileFull.SharedLink {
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

extension Box.FileFull.SharedLink {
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

extension Box.FileFull.Parent.TypeValue {
    public var description: String { rawValue }
}

extension Box.FileFull.Parent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case folder
    }
}

extension Box.FileFull.ItemStatus {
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

extension Box.FileFull.Lock.CreatedBy.TypeValue {
    public var description: String { rawValue }
}

extension Box.FileFull.Lock.CreatedBy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Box.FileFull.Lock.AppType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "gsuite": .gsuite
            case "office_wopi": .officeWopi
            case "office_wopiplus": .officeWopiplus
            case "other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gsuite: "gsuite"
        case .officeWopi: "office_wopi"
        case .officeWopiplus: "office_wopiplus"
        case .other: "other"
        case .otherValue(let value): value
        }
    }
}

extension Box.FileFull.Lock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatedBy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.FileFull.Lock.CreatedBy.TypeValue
        public var name: String?
        public var login: Coder::Coder.Text<Email::Email.Address>?

        public init(id: String, name: String? = nil, login: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.id = id
            self.name = name
            self.login = login
            self.type = .user
        }

        private init(id: String, type: Box.FileFull.Lock.CreatedBy.TypeValue, name: String?, login: Coder::Coder.Text<Email::Email.Address>?) {
            self.id = id
            self.type = type
            self.name = name
            self.login = login
        }
    }
}

extension Box.FileFull.Lock {
    public enum AppType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gsuite
        case officeWopi
        case officeWopiplus
        case other
        case otherValue(String)
    }
}

extension Box.FileFull.AllowedInviteeRoles {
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

extension Box.FileFull.Representations.Entries.Status.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "success": .success
            case "viewable": .viewable
            case "pending": .pending
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .success: "success"
        case .viewable: "viewable"
        case .pending: "pending"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension Box.FileFull.Representations.Entries.Status {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case success
        case viewable
        case pending
        case none
        case other(String)
    }
}

extension Box.FileFull.Representations.Entries {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Content: Hashable, Sendable, JSON.Coded {
        public var urlTemplate: String?

        public init(urlTemplate: String? = nil) {
            self.urlTemplate = urlTemplate
        }
    }
}

extension Box.FileFull.Representations.Entries {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Info: Hashable, Sendable, JSON.Coded {
        public var url: String?

        public init(url: String? = nil) {
            self.url = url
        }
    }
}

extension Box.FileFull.Representations.Entries {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Properties: Hashable, Sendable, JSON.Coded {
        public var dimensions: String?
        public var paged: String?
        public var thumb: String?

        public init(dimensions: String? = nil, paged: String? = nil, thumb: String? = nil) {
            self.dimensions = dimensions
            self.paged = paged
            self.thumb = thumb
        }
    }
}

extension Box.FileFull.Representations.Entries {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Status: Hashable, Sendable, JSON.Coded {
        public var state: Box.FileFull.Representations.Entries.Status.State?

        public init(state: Box.FileFull.Representations.Entries.Status.State? = nil) {
            self.state = state
        }
    }
}

extension Box.FileFull.Representations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Entries: Hashable, Sendable, JSON.Coded {
        public var content: Box.FileFull.Representations.Entries.Content?
        public var info: Box.FileFull.Representations.Entries.Info?
        public var properties: Box.FileFull.Representations.Entries.Properties?
        public var representation: String?
        public var status: Box.FileFull.Representations.Entries.Status?

        public init(
            content: Box.FileFull.Representations.Entries.Content? = nil,
            info: Box.FileFull.Representations.Entries.Info? = nil,
            properties: Box.FileFull.Representations.Entries.Properties? = nil,
            representation: String? = nil,
            status: Box.FileFull.Representations.Entries.Status? = nil
        ) {
            self.content = content
            self.info = info
            self.properties = properties
            self.representation = representation
            self.status = status
        }
    }
}

extension Box.FileFull.SharedLinkPermissionOptions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "can_preview": .canPreview
            case "can_download": .canDownload
            case "can_edit": .canEdit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .canPreview: "can_preview"
        case .canDownload: "can_download"
        case .canEdit: "can_edit"
        case .other(let value): value
        }
    }
}

extension Box.FileFull.AllowedSharedLinkAccessLevels {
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

extension Box.FileFull {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case file
    }
}

extension Box.FileFull {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileVersion: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.FileFull.FileVersion.TypeValue
        public var sha1: String?

        public init(id: String, sha1: String? = nil) {
            self.id = id
            self.sha1 = sha1
            self.type = .fileVersion
        }

        private init(id: String, type: Box.FileFull.FileVersion.TypeValue, sha1: String?) {
            self.id = id
            self.type = type
            self.sha1 = sha1
        }
    }
}

extension Box.FileFull {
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

extension Box.FileFull {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatedBy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.FileFull.CreatedBy.TypeValue
        public var name: String?
        public var login: Coder::Coder.Text<Email::Email.Address>?

        public init(id: String, name: String? = nil, login: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.id = id
            self.name = name
            self.login = login
            self.type = .user
        }

        private init(id: String, type: Box.FileFull.CreatedBy.TypeValue, name: String?, login: Coder::Coder.Text<Email::Email.Address>?) {
            self.id = id
            self.type = type
            self.name = name
            self.login = login
        }
    }
}

extension Box.FileFull {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModifiedBy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.FileFull.ModifiedBy.TypeValue
        public var name: String?
        public var login: Coder::Coder.Text<Email::Email.Address>?

        public init(id: String, name: String? = nil, login: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.id = id
            self.name = name
            self.login = login
            self.type = .user
        }

        private init(id: String, type: Box.FileFull.ModifiedBy.TypeValue, name: String?, login: Coder::Coder.Text<Email::Email.Address>?) {
            self.id = id
            self.type = type
            self.name = name
            self.login = login
        }
    }
}

extension Box.FileFull {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OwnedBy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.FileFull.OwnedBy.TypeValue
        public var name: String?
        public var login: Coder::Coder.Text<Email::Email.Address>?

        public init(id: String, name: String? = nil, login: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.id = id
            self.name = name
            self.login = login
            self.type = .user
        }

        private init(id: String, type: Box.FileFull.OwnedBy.TypeValue, name: String?, login: Coder::Coder.Text<Email::Email.Address>?) {
            self.id = id
            self.type = type
            self.name = name
            self.login = login
        }
    }
}

extension Box.FileFull {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharedLink: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var access: Box.FileFull.SharedLink.Access
        public var effectiveAccess: Box.FileFull.SharedLink.EffectiveAccess
        public var effectivePermission: Box.FileFull.SharedLink.EffectivePermission
        public var isPasswordEnabled: Bool
        public var downloadCount: Int64
        public var previewCount: Int64
        public var oneTimePasscode: Box.FileFull.SharedLink.OneTimePasscode
        public var downloadUrl: String?
        public var vanityUrl: String?
        public var vanityName: String?
        public var unsharedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var permissions: Box.FileFull.SharedLink.Permissions?

        public init(
            url: String,
            access: Box.FileFull.SharedLink.Access,
            effectiveAccess: Box.FileFull.SharedLink.EffectiveAccess,
            effectivePermission: Box.FileFull.SharedLink.EffectivePermission,
            isPasswordEnabled: Bool,
            downloadCount: Int64,
            previewCount: Int64,
            oneTimePasscode: Box.FileFull.SharedLink.OneTimePasscode,
            downloadUrl: String? = nil,
            vanityUrl: String? = nil,
            vanityName: String? = nil,
            unsharedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            permissions: Box.FileFull.SharedLink.Permissions? = nil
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

extension Box.FileFull {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parent: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.FileFull.Parent.TypeValue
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

        private init(id: String, type: Box.FileFull.Parent.TypeValue, etag: String?, sequenceId: String?, name: String?) {
            self.id = id
            self.type = type
            self.etag = etag
            self.sequenceId = sequenceId
            self.name = name
        }
    }
}

extension Box.FileFull {
    public enum ItemStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case trashed
        case deleted
        case other(String)
    }
}

extension Box.FileFull {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Permissions: Hashable, Sendable, JSON.Coded {
        public var canDelete: Bool
        public var canDownload: Bool
        public var canInviteCollaborator: Bool
        public var canRename: Bool
        public var canSetShareAccess: Bool
        public var canShare: Bool
        public var canAnnotate: Bool
        public var canComment: Bool
        public var canPreview: Bool
        public var canUpload: Bool
        public var canViewAnnotationsAll: Bool
        public var canViewAnnotationsSelf: Bool
        public var canApplyWatermark: Bool?

        public init(
            canDelete: Bool,
            canDownload: Bool,
            canInviteCollaborator: Bool,
            canRename: Bool,
            canSetShareAccess: Bool,
            canShare: Bool,
            canAnnotate: Bool,
            canComment: Bool,
            canPreview: Bool,
            canUpload: Bool,
            canViewAnnotationsAll: Bool,
            canViewAnnotationsSelf: Bool,
            canApplyWatermark: Bool? = nil
        ) {
            self.canDelete = canDelete
            self.canDownload = canDownload
            self.canInviteCollaborator = canInviteCollaborator
            self.canRename = canRename
            self.canSetShareAccess = canSetShareAccess
            self.canShare = canShare
            self.canAnnotate = canAnnotate
            self.canComment = canComment
            self.canPreview = canPreview
            self.canUpload = canUpload
            self.canViewAnnotationsAll = canViewAnnotationsAll
            self.canViewAnnotationsSelf = canViewAnnotationsSelf
            self.canApplyWatermark = canApplyWatermark
        }
    }
}

extension Box.FileFull {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Lock: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: String?
        public var createdBy: Box.FileFull.Lock.CreatedBy?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var expiredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var isDownloadPrevented: Bool?
        public var appType: Box.FileFull.Lock.AppType?

        public init(
            id: String? = nil,
            type: String? = nil,
            createdBy: Box.FileFull.Lock.CreatedBy? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            expiredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            isDownloadPrevented: Bool? = nil,
            appType: Box.FileFull.Lock.AppType? = nil
        ) {
            self.id = id
            self.type = type
            self.createdBy = createdBy
            self.createdAt = createdAt
            self.expiredAt = expiredAt
            self.isDownloadPrevented = isDownloadPrevented
            self.appType = appType
        }
    }
}

extension Box.FileFull {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExpiringEmbedLink: Hashable, Sendable, JSON.Coded {
        public var accessToken: String?
        public var expiresIn: Int64?
        public var tokenType: String?
        public var restrictedTo: [Box.ResourceScope]?
        public var url: String?

        public init(accessToken: String? = nil, expiresIn: Int64? = nil, tokenType: String? = nil, restrictedTo: [Box.ResourceScope]? = nil, url: String? = nil) {
            self.accessToken = accessToken
            self.expiresIn = expiresIn
            self.tokenType = tokenType
            self.restrictedTo = restrictedTo
            self.url = url
        }
    }
}

extension Box.FileFull {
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

extension Box.FileFull {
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

extension Box.FileFull {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Representations: Hashable, Sendable, JSON.Coded {
        public var entries: [Box.FileFull.Representations.Entries]?

        public init(entries: [Box.FileFull.Representations.Entries]? = nil) {
            self.entries = entries
        }
    }
}

extension Box.FileFull {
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

extension Box.FileFull {
    public enum SharedLinkPermissionOptions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case canPreview
        case canDownload
        case canEdit
        case other(String)
    }
}

extension Box.FileFull {
    public enum AllowedSharedLinkAccessLevels: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case company
        case collaborators
        case other(String)
    }
}

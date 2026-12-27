public import Coder
public import Email
import Email_JSON
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct File: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.File.TypeValue
        public var etag: String?
        public var sequenceId: String?
        public var name: String?
        public var sha1: String?
        public var fileVersion: Box.File.FileVersion?
        public var description: String?
        public var size: Int64?
        public var pathCollection: Box.File.PathCollection?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var trashedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var purgedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var contentCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var contentModifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdBy: Box.File.CreatedBy?
        public var modifiedBy: Box.File.ModifiedBy?
        public var ownedBy: Box.File.OwnedBy?
        public var sharedLink: Box.File.SharedLink?
        public var parent: Box.File.Parent?
        public var itemStatus: Box.File.ItemStatus?

        public init(
            id: String,
            etag: String? = nil,
            sequenceId: String? = nil,
            name: String? = nil,
            sha1: String? = nil,
            fileVersion: Box.File.FileVersion? = nil,
            description: String? = nil,
            size: Int64? = nil,
            pathCollection: Box.File.PathCollection? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            trashedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            purgedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            contentCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            contentModifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBy: Box.File.CreatedBy? = nil,
            modifiedBy: Box.File.ModifiedBy? = nil,
            ownedBy: Box.File.OwnedBy? = nil,
            sharedLink: Box.File.SharedLink? = nil,
            parent: Box.File.Parent? = nil,
            itemStatus: Box.File.ItemStatus? = nil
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
            self.type = .file
        }

        private init(
            id: String,
            type: Box.File.TypeValue,
            etag: String?,
            sequenceId: String?,
            name: String?,
            sha1: String?,
            fileVersion: Box.File.FileVersion?,
            description: String?,
            size: Int64?,
            pathCollection: Box.File.PathCollection?,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            trashedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            purgedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            contentCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            contentModifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            createdBy: Box.File.CreatedBy?,
            modifiedBy: Box.File.ModifiedBy?,
            ownedBy: Box.File.OwnedBy?,
            sharedLink: Box.File.SharedLink?,
            parent: Box.File.Parent?,
            itemStatus: Box.File.ItemStatus?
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
        }
    }
}

extension Box.File.TypeValue {
    public var description: String { rawValue }
}

extension Box.File.FileVersion.TypeValue {
    public var description: String { rawValue }
}

extension Box.File.FileVersion {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileVersion = "file_version"
    }
}

extension Box.File.CreatedBy.TypeValue {
    public var description: String { rawValue }
}

extension Box.File.CreatedBy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Box.File.ModifiedBy.TypeValue {
    public var description: String { rawValue }
}

extension Box.File.ModifiedBy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Box.File.OwnedBy.TypeValue {
    public var description: String { rawValue }
}

extension Box.File.OwnedBy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Box.File.SharedLink.Access {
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

extension Box.File.SharedLink.EffectiveAccess {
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

extension Box.File.SharedLink.EffectivePermission {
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

extension Box.File.SharedLink {
    public enum Access: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case company
        case collaborators
        case other(String)
    }
}

extension Box.File.SharedLink {
    public enum EffectiveAccess: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case company
        case collaborators
        case other(String)
    }
}

extension Box.File.SharedLink {
    public enum EffectivePermission: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case canEdit
        case canDownload
        case canPreview
        case noAccess
        case other(String)
    }
}

extension Box.File.SharedLink {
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

extension Box.File.SharedLink {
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

extension Box.File.Parent.TypeValue {
    public var description: String { rawValue }
}

extension Box.File.Parent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case folder
    }
}

extension Box.File.ItemStatus {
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

extension Box.File {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case file
    }
}

extension Box.File {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileVersion: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.File.FileVersion.TypeValue
        public var sha1: String?

        public init(id: String, sha1: String? = nil) {
            self.id = id
            self.sha1 = sha1
            self.type = .fileVersion
        }

        private init(id: String, type: Box.File.FileVersion.TypeValue, sha1: String?) {
            self.id = id
            self.type = type
            self.sha1 = sha1
        }
    }
}

extension Box.File {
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

extension Box.File {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatedBy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.File.CreatedBy.TypeValue
        public var name: String?
        public var login: Coder::Coder.Text<Email::Email.Address>?

        public init(id: String, name: String? = nil, login: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.id = id
            self.name = name
            self.login = login
            self.type = .user
        }

        private init(id: String, type: Box.File.CreatedBy.TypeValue, name: String?, login: Coder::Coder.Text<Email::Email.Address>?) {
            self.id = id
            self.type = type
            self.name = name
            self.login = login
        }
    }
}

extension Box.File {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModifiedBy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.File.ModifiedBy.TypeValue
        public var name: String?
        public var login: Coder::Coder.Text<Email::Email.Address>?

        public init(id: String, name: String? = nil, login: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.id = id
            self.name = name
            self.login = login
            self.type = .user
        }

        private init(id: String, type: Box.File.ModifiedBy.TypeValue, name: String?, login: Coder::Coder.Text<Email::Email.Address>?) {
            self.id = id
            self.type = type
            self.name = name
            self.login = login
        }
    }
}

extension Box.File {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OwnedBy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.File.OwnedBy.TypeValue
        public var name: String?
        public var login: Coder::Coder.Text<Email::Email.Address>?

        public init(id: String, name: String? = nil, login: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.id = id
            self.name = name
            self.login = login
            self.type = .user
        }

        private init(id: String, type: Box.File.OwnedBy.TypeValue, name: String?, login: Coder::Coder.Text<Email::Email.Address>?) {
            self.id = id
            self.type = type
            self.name = name
            self.login = login
        }
    }
}

extension Box.File {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharedLink: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var access: Box.File.SharedLink.Access
        public var effectiveAccess: Box.File.SharedLink.EffectiveAccess
        public var effectivePermission: Box.File.SharedLink.EffectivePermission
        public var isPasswordEnabled: Bool
        public var downloadCount: Int64
        public var previewCount: Int64
        public var oneTimePasscode: Box.File.SharedLink.OneTimePasscode
        public var downloadUrl: String?
        public var vanityUrl: String?
        public var vanityName: String?
        public var unsharedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var permissions: Box.File.SharedLink.Permissions?

        public init(
            url: String,
            access: Box.File.SharedLink.Access,
            effectiveAccess: Box.File.SharedLink.EffectiveAccess,
            effectivePermission: Box.File.SharedLink.EffectivePermission,
            isPasswordEnabled: Bool,
            downloadCount: Int64,
            previewCount: Int64,
            oneTimePasscode: Box.File.SharedLink.OneTimePasscode,
            downloadUrl: String? = nil,
            vanityUrl: String? = nil,
            vanityName: String? = nil,
            unsharedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            permissions: Box.File.SharedLink.Permissions? = nil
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

extension Box.File {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parent: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.File.Parent.TypeValue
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

        private init(id: String, type: Box.File.Parent.TypeValue, etag: String?, sequenceId: String?, name: String?) {
            self.id = id
            self.type = type
            self.etag = etag
            self.sequenceId = sequenceId
            self.name = name
        }
    }
}

extension Box.File {
    public enum ItemStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case trashed
        case deleted
        case other(String)
    }
}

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
    public struct UserFull: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.UserFull.TypeValue
        public var name: String?
        public var login: Coder::Coder.Text<Email::Email.Address>?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var language: String?
        public var timezone: String?
        public var spaceAmount: Int64?
        public var spaceUsed: Int64?
        public var maxUploadSize: Int64?
        public var status: Box.UserFull.Status?
        public var jobTitle: String?
        public var phone: String?
        public var address: String?
        public var avatarUrl: String?
        public var notificationEmail: Box.UserFull.NotificationEmail?
        public var role: Box.UserFull.Role?
        public var trackingCodes: [Box.TrackingCode]?
        public var canSeeManagedUsers: Bool?
        public var isSyncEnabled: Bool?
        public var isExternalCollabRestricted: Bool?
        public var isExemptFromDeviceLimits: Bool?
        public var isExemptFromLoginVerification: Bool?
        public var isCollaboratedContentAvailableWhenOwnerInactive: Bool?
        public var enterprise: Box.UserFull.Enterprise?
        public var myTags: [String]?
        public var hostname: String?
        public var isPlatformAccessOnly: Bool?
        public var externalAppUserId: String?

        public init(
            id: String,
            name: String? = nil,
            login: Coder::Coder.Text<Email::Email.Address>? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            language: String? = nil,
            timezone: String? = nil,
            spaceAmount: Int64? = nil,
            spaceUsed: Int64? = nil,
            maxUploadSize: Int64? = nil,
            status: Box.UserFull.Status? = nil,
            jobTitle: String? = nil,
            phone: String? = nil,
            address: String? = nil,
            avatarUrl: String? = nil,
            notificationEmail: Box.UserFull.NotificationEmail? = nil,
            role: Box.UserFull.Role? = nil,
            trackingCodes: [Box.TrackingCode]? = nil,
            canSeeManagedUsers: Bool? = nil,
            isSyncEnabled: Bool? = nil,
            isExternalCollabRestricted: Bool? = nil,
            isExemptFromDeviceLimits: Bool? = nil,
            isExemptFromLoginVerification: Bool? = nil,
            isCollaboratedContentAvailableWhenOwnerInactive: Bool? = nil,
            enterprise: Box.UserFull.Enterprise? = nil,
            myTags: [String]? = nil,
            hostname: String? = nil,
            isPlatformAccessOnly: Bool? = nil,
            externalAppUserId: String? = nil
        ) {
            self.id = id
            self.name = name
            self.login = login
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
            self.language = language
            self.timezone = timezone
            self.spaceAmount = spaceAmount
            self.spaceUsed = spaceUsed
            self.maxUploadSize = maxUploadSize
            self.status = status
            self.jobTitle = jobTitle
            self.phone = phone
            self.address = address
            self.avatarUrl = avatarUrl
            self.notificationEmail = notificationEmail
            self.role = role
            self.trackingCodes = trackingCodes
            self.canSeeManagedUsers = canSeeManagedUsers
            self.isSyncEnabled = isSyncEnabled
            self.isExternalCollabRestricted = isExternalCollabRestricted
            self.isExemptFromDeviceLimits = isExemptFromDeviceLimits
            self.isExemptFromLoginVerification = isExemptFromLoginVerification
            self.isCollaboratedContentAvailableWhenOwnerInactive = isCollaboratedContentAvailableWhenOwnerInactive
            self.enterprise = enterprise
            self.myTags = myTags
            self.hostname = hostname
            self.isPlatformAccessOnly = isPlatformAccessOnly
            self.externalAppUserId = externalAppUserId
            self.type = .user
        }

        private init(
            id: String,
            type: Box.UserFull.TypeValue,
            name: String?,
            login: Coder::Coder.Text<Email::Email.Address>?,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            language: String?,
            timezone: String?,
            spaceAmount: Int64?,
            spaceUsed: Int64?,
            maxUploadSize: Int64?,
            status: Box.UserFull.Status?,
            jobTitle: String?,
            phone: String?,
            address: String?,
            avatarUrl: String?,
            notificationEmail: Box.UserFull.NotificationEmail?,
            role: Box.UserFull.Role?,
            trackingCodes: [Box.TrackingCode]?,
            canSeeManagedUsers: Bool?,
            isSyncEnabled: Bool?,
            isExternalCollabRestricted: Bool?,
            isExemptFromDeviceLimits: Bool?,
            isExemptFromLoginVerification: Bool?,
            isCollaboratedContentAvailableWhenOwnerInactive: Bool?,
            enterprise: Box.UserFull.Enterprise?,
            myTags: [String]?,
            hostname: String?,
            isPlatformAccessOnly: Bool?,
            externalAppUserId: String?
        ) {
            self.id = id
            self.type = type
            self.name = name
            self.login = login
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
            self.language = language
            self.timezone = timezone
            self.spaceAmount = spaceAmount
            self.spaceUsed = spaceUsed
            self.maxUploadSize = maxUploadSize
            self.status = status
            self.jobTitle = jobTitle
            self.phone = phone
            self.address = address
            self.avatarUrl = avatarUrl
            self.notificationEmail = notificationEmail
            self.role = role
            self.trackingCodes = trackingCodes
            self.canSeeManagedUsers = canSeeManagedUsers
            self.isSyncEnabled = isSyncEnabled
            self.isExternalCollabRestricted = isExternalCollabRestricted
            self.isExemptFromDeviceLimits = isExemptFromDeviceLimits
            self.isExemptFromLoginVerification = isExemptFromLoginVerification
            self.isCollaboratedContentAvailableWhenOwnerInactive = isCollaboratedContentAvailableWhenOwnerInactive
            self.enterprise = enterprise
            self.myTags = myTags
            self.hostname = hostname
            self.isPlatformAccessOnly = isPlatformAccessOnly
            self.externalAppUserId = externalAppUserId
        }
    }
}

extension Box.UserFull.TypeValue {
    public var description: String { rawValue }
}

extension Box.UserFull.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "cannot_delete_edit": .cannotDeleteEdit
            case "cannot_delete_edit_upload": .cannotDeleteEditUpload
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .cannotDeleteEdit: "cannot_delete_edit"
        case .cannotDeleteEditUpload: "cannot_delete_edit_upload"
        case .other(let value): value
        }
    }
}

extension Box.UserFull.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "admin": .admin
            case "coadmin": .coadmin
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .admin: "admin"
        case .coadmin: "coadmin"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension Box.UserFull {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Box.UserFull {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case cannotDeleteEdit
        case cannotDeleteEditUpload
        case other(String)
    }
}

extension Box.UserFull {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotificationEmail: Hashable, Sendable, JSON.Coded {
        public var email: String?
        public var isConfirmed: Bool?

        public init(email: String? = nil, isConfirmed: Bool? = nil) {
            self.email = email
            self.isConfirmed = isConfirmed
        }
    }
}

extension Box.UserFull {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case coadmin
        case user
        case other(String)
    }
}

extension Box.UserFull {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Enterprise: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: String?
        public var name: String?

        public init(id: String? = nil, type: String? = nil, name: String? = nil) {
            self.id = id
            self.type = type
            self.name = name
        }
    }
}

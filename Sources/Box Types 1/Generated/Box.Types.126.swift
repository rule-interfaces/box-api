public import Coder
public import Email
import Email_JSON
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.User.TypeValue
        public var name: String?
        public var login: Coder::Coder.Text<Email::Email.Address>?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var language: String?
        public var timezone: String?
        public var spaceAmount: Int64?
        public var spaceUsed: Int64?
        public var maxUploadSize: Int64?
        public var status: Box.User.Status?
        public var jobTitle: String?
        public var phone: String?
        public var address: String?
        public var avatarUrl: String?
        public var notificationEmail: Box.User.NotificationEmail?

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
            status: Box.User.Status? = nil,
            jobTitle: String? = nil,
            phone: String? = nil,
            address: String? = nil,
            avatarUrl: String? = nil,
            notificationEmail: Box.User.NotificationEmail? = nil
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
            self.type = .user
        }

        private init(
            id: String,
            type: Box.User.TypeValue,
            name: String?,
            login: Coder::Coder.Text<Email::Email.Address>?,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            language: String?,
            timezone: String?,
            spaceAmount: Int64?,
            spaceUsed: Int64?,
            maxUploadSize: Int64?,
            status: Box.User.Status?,
            jobTitle: String?,
            phone: String?,
            address: String?,
            avatarUrl: String?,
            notificationEmail: Box.User.NotificationEmail?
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
        }
    }
}

extension Box.User.TypeValue {
    public var description: String { rawValue }
}

extension Box.User.Status {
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

extension Box.User {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Box.User {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case cannotDeleteEdit
        case cannotDeleteEditUpload
        case other(String)
    }
}

extension Box.User {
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

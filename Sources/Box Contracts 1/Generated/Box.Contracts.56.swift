public import Box_Types
public import Box_Types_1
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension BoxContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            var me: BoxContracts1.Users.Me { get }
            var terminateSessions: BoxContracts1.Users.TerminateSessions { get }
            var avatar: BoxContracts1.Users.Avatar { get }
            var emailAliases: BoxContracts1.Users.EmailAliases { get }
            var memberships: BoxContracts1.Users.Memberships { get }
            var folders: BoxContracts1.Users.Folders { get }
            func list(_ query: BoxContracts1.Users.Request.ListQuery) async throws(Box.Failure) -> Box.Users
            func create(_ query: BoxContracts1.Users.Request.CreateQuery, _ request: BoxContracts1.Users.Request.Create) async throws(Box.Failure) -> Box.UserFull
            func get(userId: String, _ query: BoxContracts1.Users.Request.GetQuery) async throws(Box.Failure) -> Box.UserFull
            func update(userId: String, _ query: BoxContracts1.Users.Request.UpdateQuery, _ request: BoxContracts1.Users.Request.Update) async throws(Box.Failure) -> Box.UserFull
            func delete(userId: String, _ query: BoxContracts1.Users.Request.DeleteQuery) async throws(Box.Failure)
        }
    }
}

extension BoxContracts1.Users: HTTP.Interface {}

extension BoxContracts1.Users.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/users"
        HTTP.Query.form(BoxContracts1.Users.Request.ListQuery.self)
    }
}

extension BoxContracts1.Users.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2.0/users"
        HTTP.Query.form(BoxContracts1.Users.Request.CreateQuery.self)
        HTTP.Body.json(BoxContracts1.Users.Request.Create.self)
    }
}

extension BoxContracts1.Users.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("2.0/users/me")
        "2.0/users"
        \.userId
        HTTP.Query.form(BoxContracts1.Users.Request.GetQuery.self)
    }
}

extension BoxContracts1.Users.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2.0/users"
        \.userId
        HTTP.Query.form(BoxContracts1.Users.Request.UpdateQuery.self)
        HTTP.Body.json(BoxContracts1.Users.Request.Update.self)
    }
}

extension BoxContracts1.Users.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2.0/users"
        \.userId
        HTTP.Query.form(BoxContracts1.Users.Request.DeleteQuery.self)
    }
}

extension BoxContracts1.Users {
    public enum Request {}
}

extension BoxContracts1.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var filterTerm: String?
        public var userType: BoxContracts1.Users.Request.ListQuery.UserType?
        public var externalAppUserId: String?
        public var fields: Box.Joined<String>?
        public var offset: Int64?
        public var limit: Int64?
        public var usemarker: Bool?
        public var marker: String?

        public init(
            filterTerm: String? = nil,
            userType: BoxContracts1.Users.Request.ListQuery.UserType? = nil,
            externalAppUserId: String? = nil,
            fields: Box.Joined<String>? = nil,
            offset: Int64? = nil,
            limit: Int64? = nil,
            usemarker: Bool? = nil,
            marker: String? = nil
        ) {
            self.filterTerm = filterTerm
            self.userType = userType
            self.externalAppUserId = externalAppUserId
            self.fields = fields
            self.offset = offset
            self.limit = limit
            self.usemarker = usemarker
            self.marker = marker
        }
    }
}

extension BoxContracts1.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: Box.Joined<String>?

        public init(fields: Box.Joined<String>? = nil) {
            self.fields = fields
        }
    }
}

extension BoxContracts1.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var login: String?
        public var isPlatformAccessOnly: Bool?
        public var role: BoxContracts1.Users.Request.Create.Role?
        public var language: String?
        public var isSyncEnabled: Bool?
        public var jobTitle: String?
        public var phone: String?
        public var address: String?
        public var spaceAmount: Int64?
        public var trackingCodes: [Box.TrackingCode]?
        public var canSeeManagedUsers: Bool?
        public var timezone: String?
        public var isExternalCollabRestricted: Bool?
        public var isExemptFromDeviceLimits: Bool?
        public var isExemptFromLoginVerification: Bool?
        public var status: BoxContracts1.Users.Request.Create.Status?
        public var externalAppUserId: String?

        public init(
            name: String,
            login: String? = nil,
            isPlatformAccessOnly: Bool? = nil,
            role: BoxContracts1.Users.Request.Create.Role? = nil,
            language: String? = nil,
            isSyncEnabled: Bool? = nil,
            jobTitle: String? = nil,
            phone: String? = nil,
            address: String? = nil,
            spaceAmount: Int64? = nil,
            trackingCodes: [Box.TrackingCode]? = nil,
            canSeeManagedUsers: Bool? = nil,
            timezone: String? = nil,
            isExternalCollabRestricted: Bool? = nil,
            isExemptFromDeviceLimits: Bool? = nil,
            isExemptFromLoginVerification: Bool? = nil,
            status: BoxContracts1.Users.Request.Create.Status? = nil,
            externalAppUserId: String? = nil
        ) {
            self.name = name
            self.login = login
            self.isPlatformAccessOnly = isPlatformAccessOnly
            self.role = role
            self.language = language
            self.isSyncEnabled = isSyncEnabled
            self.jobTitle = jobTitle
            self.phone = phone
            self.address = address
            self.spaceAmount = spaceAmount
            self.trackingCodes = trackingCodes
            self.canSeeManagedUsers = canSeeManagedUsers
            self.timezone = timezone
            self.isExternalCollabRestricted = isExternalCollabRestricted
            self.isExemptFromDeviceLimits = isExemptFromDeviceLimits
            self.isExemptFromLoginVerification = isExemptFromLoginVerification
            self.status = status
            self.externalAppUserId = externalAppUserId
        }
    }
}

extension BoxContracts1.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: Box.Joined<String>?

        public init(fields: Box.Joined<String>? = nil) {
            self.fields = fields
        }
    }
}

extension BoxContracts1.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var fields: Box.Joined<String>?

        public init(fields: Box.Joined<String>? = nil) {
            self.fields = fields
        }
    }
}

extension BoxContracts1.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var enterprise: String?
        public var notify: Bool?
        public var name: String?
        public var login: String?
        public var role: BoxContracts1.Users.Request.Update.Role?
        public var language: String?
        public var isSyncEnabled: Bool?
        public var jobTitle: String?
        public var phone: String?
        public var address: String?
        public var trackingCodes: [Box.TrackingCode]?
        public var canSeeManagedUsers: Bool?
        public var timezone: String?
        public var isExternalCollabRestricted: Bool?
        public var isExemptFromDeviceLimits: Bool?
        public var isExemptFromLoginVerification: Bool?
        public var isPasswordResetRequired: Bool?
        public var isCollaboratedContentAvailableWhenOwnerInactive: Bool?
        public var status: BoxContracts1.Users.Request.Update.Status?
        public var spaceAmount: Int64?
        public var notificationEmail: BoxContracts1.Users.Request.Update.NotificationEmail?
        public var externalAppUserId: String?

        public init(
            enterprise: String? = nil,
            notify: Bool? = nil,
            name: String? = nil,
            login: String? = nil,
            role: BoxContracts1.Users.Request.Update.Role? = nil,
            language: String? = nil,
            isSyncEnabled: Bool? = nil,
            jobTitle: String? = nil,
            phone: String? = nil,
            address: String? = nil,
            trackingCodes: [Box.TrackingCode]? = nil,
            canSeeManagedUsers: Bool? = nil,
            timezone: String? = nil,
            isExternalCollabRestricted: Bool? = nil,
            isExemptFromDeviceLimits: Bool? = nil,
            isExemptFromLoginVerification: Bool? = nil,
            isPasswordResetRequired: Bool? = nil,
            isCollaboratedContentAvailableWhenOwnerInactive: Bool? = nil,
            status: BoxContracts1.Users.Request.Update.Status? = nil,
            spaceAmount: Int64? = nil,
            notificationEmail: BoxContracts1.Users.Request.Update.NotificationEmail? = nil,
            externalAppUserId: String? = nil
        ) {
            self.enterprise = enterprise
            self.notify = notify
            self.name = name
            self.login = login
            self.role = role
            self.language = language
            self.isSyncEnabled = isSyncEnabled
            self.jobTitle = jobTitle
            self.phone = phone
            self.address = address
            self.trackingCodes = trackingCodes
            self.canSeeManagedUsers = canSeeManagedUsers
            self.timezone = timezone
            self.isExternalCollabRestricted = isExternalCollabRestricted
            self.isExemptFromDeviceLimits = isExemptFromDeviceLimits
            self.isExemptFromLoginVerification = isExemptFromLoginVerification
            self.isPasswordResetRequired = isPasswordResetRequired
            self.isCollaboratedContentAvailableWhenOwnerInactive = isCollaboratedContentAvailableWhenOwnerInactive
            self.status = status
            self.spaceAmount = spaceAmount
            self.notificationEmail = notificationEmail
            self.externalAppUserId = externalAppUserId
        }
    }
}

extension BoxContracts1.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var notify: Bool?
        public var force: Bool?

        public init(notify: Bool? = nil, force: Bool? = nil) {
            self.notify = notify
            self.force = force
        }
    }
}

extension BoxContracts1.Users.Request.ListQuery.UserType {
    public var description: String { rawValue }
}

extension BoxContracts1.Users.Request.ListQuery {
    public enum UserType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case all
        case managed
        case external
    }
}

extension BoxContracts1.Users.Request.Create.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "coadmin": .coadmin
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .coadmin: "coadmin"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension BoxContracts1.Users.Request.Create.Status {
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

extension BoxContracts1.Users.Request.Create {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case coadmin
        case user
        case other(String)
    }
}

extension BoxContracts1.Users.Request.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case cannotDeleteEdit
        case cannotDeleteEditUpload
        case other(String)
    }
}

extension BoxContracts1.Users.Request.Update.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "coadmin": .coadmin
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .coadmin: "coadmin"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension BoxContracts1.Users.Request.Update.Status {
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

extension BoxContracts1.Users.Request.Update {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case coadmin
        case user
        case other(String)
    }
}

extension BoxContracts1.Users.Request.Update {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case cannotDeleteEdit
        case cannotDeleteEditUpload
        case other(String)
    }
}

extension BoxContracts1.Users.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotificationEmail: Hashable, Sendable, JSON.Coded {
        public var email: String?

        public init(email: String? = nil) {
            self.email = email
        }
    }
}

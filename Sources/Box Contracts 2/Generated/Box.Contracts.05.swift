public import Box_Types
public import Box_Types_1
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension BoxContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Groups: Groups.Interface, Sendable {
        public protocol Interface {
            var terminateSessions: BoxContracts2.Groups.TerminateSessions { get }
            var memberships: BoxContracts2.Groups.Memberships { get }
            var collaborations: BoxContracts2.Groups.Collaborations { get }
            func list(_ query: BoxContracts2.Groups.Request.ListQuery) async throws(Box.Failure) -> Box.Groups
            func create(_ query: BoxContracts2.Groups.Request.CreateQuery, _ request: BoxContracts2.Groups.Request.Create) async throws(Box.Failure) -> Box.GroupFull
            func get(groupId: String, _ query: BoxContracts2.Groups.Request.GetQuery) async throws(Box.Failure) -> Box.GroupFull
            func update(groupId: String, _ query: BoxContracts2.Groups.Request.UpdateQuery, _ request: BoxContracts2.Groups.Request.Update) async throws(Box.Failure) -> Box.GroupFull
            func delete(groupId: String) async throws(Box.Failure)
        }
    }
}

extension BoxContracts2.Groups: HTTP.Interface {}

extension BoxContracts2.Groups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/groups"
        HTTP.Query.form(BoxContracts2.Groups.Request.ListQuery.self)
    }
}

extension BoxContracts2.Groups.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2.0/groups"
        HTTP.Query.form(BoxContracts2.Groups.Request.CreateQuery.self)
        HTTP.Body.json(BoxContracts2.Groups.Request.Create.self)
    }
}

extension BoxContracts2.Groups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/groups"
        \.groupId
        HTTP.Query.form(BoxContracts2.Groups.Request.GetQuery.self)
    }
}

extension BoxContracts2.Groups.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2.0/groups"
        \.groupId
        HTTP.Query.form(BoxContracts2.Groups.Request.UpdateQuery.self)
        HTTP.Body.json(BoxContracts2.Groups.Request.Update.self)
    }
}

extension BoxContracts2.Groups.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2.0/groups"
        \.groupId
    }
}

extension BoxContracts2.Groups {
    public enum Request {}
}

extension BoxContracts2.Groups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var filterTerm: String?
        public var fields: Box.Joined<String>?
        public var limit: Int64?
        public var offset: Int64?

        public init(filterTerm: String? = nil, fields: Box.Joined<String>? = nil, limit: Int64? = nil, offset: Int64? = nil) {
            self.filterTerm = filterTerm
            self.fields = fields
            self.limit = limit
            self.offset = offset
        }
    }
}

extension BoxContracts2.Groups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: Box.Joined<String>?

        public init(fields: Box.Joined<String>? = nil) {
            self.fields = fields
        }
    }
}

extension BoxContracts2.Groups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var provenance: String?
        public var externalSyncIdentifier: String?
        public var description: String?
        public var invitabilityLevel: BoxContracts2.Groups.Request.Create.InvitabilityLevel?
        public var memberViewabilityLevel: BoxContracts2.Groups.Request.Create.MemberViewabilityLevel?

        public init(
            name: String,
            provenance: String? = nil,
            externalSyncIdentifier: String? = nil,
            description: String? = nil,
            invitabilityLevel: BoxContracts2.Groups.Request.Create.InvitabilityLevel? = nil,
            memberViewabilityLevel: BoxContracts2.Groups.Request.Create.MemberViewabilityLevel? = nil
        ) {
            self.name = name
            self.provenance = provenance
            self.externalSyncIdentifier = externalSyncIdentifier
            self.description = description
            self.invitabilityLevel = invitabilityLevel
            self.memberViewabilityLevel = memberViewabilityLevel
        }
    }
}

extension BoxContracts2.Groups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: Box.Joined<String>?

        public init(fields: Box.Joined<String>? = nil) {
            self.fields = fields
        }
    }
}

extension BoxContracts2.Groups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var fields: Box.Joined<String>?

        public init(fields: Box.Joined<String>? = nil) {
            self.fields = fields
        }
    }
}

extension BoxContracts2.Groups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var provenance: String?
        public var externalSyncIdentifier: String?
        public var description: String?
        public var invitabilityLevel: BoxContracts2.Groups.Request.Update.InvitabilityLevel?
        public var memberViewabilityLevel: BoxContracts2.Groups.Request.Update.MemberViewabilityLevel?

        public init(
            name: String? = nil,
            provenance: String? = nil,
            externalSyncIdentifier: String? = nil,
            description: String? = nil,
            invitabilityLevel: BoxContracts2.Groups.Request.Update.InvitabilityLevel? = nil,
            memberViewabilityLevel: BoxContracts2.Groups.Request.Update.MemberViewabilityLevel? = nil
        ) {
            self.name = name
            self.provenance = provenance
            self.externalSyncIdentifier = externalSyncIdentifier
            self.description = description
            self.invitabilityLevel = invitabilityLevel
            self.memberViewabilityLevel = memberViewabilityLevel
        }
    }
}

extension BoxContracts2.Groups.Request.Create.InvitabilityLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "admins_only": .adminsOnly
            case "admins_and_members": .adminsAndMembers
            case "all_managed_users": .allManagedUsers
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .adminsOnly: "admins_only"
        case .adminsAndMembers: "admins_and_members"
        case .allManagedUsers: "all_managed_users"
        case .other(let value): value
        }
    }
}

extension BoxContracts2.Groups.Request.Create.MemberViewabilityLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "admins_only": .adminsOnly
            case "admins_and_members": .adminsAndMembers
            case "all_managed_users": .allManagedUsers
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .adminsOnly: "admins_only"
        case .adminsAndMembers: "admins_and_members"
        case .allManagedUsers: "all_managed_users"
        case .other(let value): value
        }
    }
}

extension BoxContracts2.Groups.Request.Create {
    public enum InvitabilityLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adminsOnly
        case adminsAndMembers
        case allManagedUsers
        case other(String)
    }
}

extension BoxContracts2.Groups.Request.Create {
    public enum MemberViewabilityLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adminsOnly
        case adminsAndMembers
        case allManagedUsers
        case other(String)
    }
}

extension BoxContracts2.Groups.Request.Update.InvitabilityLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "admins_only": .adminsOnly
            case "admins_and_members": .adminsAndMembers
            case "all_managed_users": .allManagedUsers
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .adminsOnly: "admins_only"
        case .adminsAndMembers: "admins_and_members"
        case .allManagedUsers: "all_managed_users"
        case .other(let value): value
        }
    }
}

extension BoxContracts2.Groups.Request.Update.MemberViewabilityLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "admins_only": .adminsOnly
            case "admins_and_members": .adminsAndMembers
            case "all_managed_users": .allManagedUsers
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .adminsOnly: "admins_only"
        case .adminsAndMembers: "admins_and_members"
        case .allManagedUsers: "all_managed_users"
        case .other(let value): value
        }
    }
}

extension BoxContracts2.Groups.Request.Update {
    public enum InvitabilityLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adminsOnly
        case adminsAndMembers
        case allManagedUsers
        case other(String)
    }
}

extension BoxContracts2.Groups.Request.Update {
    public enum MemberViewabilityLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adminsOnly
        case adminsAndMembers
        case allManagedUsers
        case other(String)
    }
}

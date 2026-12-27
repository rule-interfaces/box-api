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
    public struct GroupMemberships: GroupMemberships.Interface, Sendable {
        public protocol Interface {
            func create(_ query: BoxContracts2.GroupMemberships.Request.CreateQuery, _ request: BoxContracts2.GroupMemberships.Request.Create) async throws(Box.Failure) -> Box.GroupMembership
            func get(groupMembershipId: String, _ query: BoxContracts2.GroupMemberships.Request.GetQuery) async throws(Box.Failure) -> Box.GroupMembership
            func update(
                groupMembershipId: String,
                _ query: BoxContracts2.GroupMemberships.Request.UpdateQuery,
                _ request: BoxContracts2.GroupMemberships.Request.Update
            ) async throws(Box.Failure) -> Box.GroupMembership
            func delete(groupMembershipId: String) async throws(Box.Failure)
        }
    }
}

extension BoxContracts2.GroupMemberships: HTTP.Interface {}

extension BoxContracts2.GroupMemberships.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2.0/group_memberships"
        HTTP.Query.form(BoxContracts2.GroupMemberships.Request.CreateQuery.self)
        HTTP.Body.json(BoxContracts2.GroupMemberships.Request.Create.self)
    }
}

extension BoxContracts2.GroupMemberships.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/group_memberships"
        \.groupMembershipId
        HTTP.Query.form(BoxContracts2.GroupMemberships.Request.GetQuery.self)
    }
}

extension BoxContracts2.GroupMemberships.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2.0/group_memberships"
        \.groupMembershipId
        HTTP.Query.form(BoxContracts2.GroupMemberships.Request.UpdateQuery.self)
        HTTP.Body.json(BoxContracts2.GroupMemberships.Request.Update.self)
    }
}

extension BoxContracts2.GroupMemberships.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2.0/group_memberships"
        \.groupMembershipId
    }
}

extension BoxContracts2.GroupMemberships {
    public enum Request {}
}

extension BoxContracts2.GroupMemberships.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: Box.Joined<String>?

        public init(fields: Box.Joined<String>? = nil) {
            self.fields = fields
        }
    }
}

extension BoxContracts2.GroupMemberships.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var user: BoxContracts2.GroupMemberships.Request.Create.User
        public var group: BoxContracts2.GroupMemberships.Request.Create.Group
        public var role: BoxContracts2.GroupMemberships.Request.Create.Role?
        public var configurablePermissions: [String: Bool]?

        public init(
            user: BoxContracts2.GroupMemberships.Request.Create.User,
            group: BoxContracts2.GroupMemberships.Request.Create.Group,
            role: BoxContracts2.GroupMemberships.Request.Create.Role? = nil,
            configurablePermissions: [String: Bool]? = nil
        ) {
            self.user = user
            self.group = group
            self.role = role
            self.configurablePermissions = configurablePermissions
        }
    }
}

extension BoxContracts2.GroupMemberships.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: Box.Joined<String>?

        public init(fields: Box.Joined<String>? = nil) {
            self.fields = fields
        }
    }
}

extension BoxContracts2.GroupMemberships.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var fields: Box.Joined<String>?

        public init(fields: Box.Joined<String>? = nil) {
            self.fields = fields
        }
    }
}

extension BoxContracts2.GroupMemberships.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var role: BoxContracts2.GroupMemberships.Request.Update.Role?
        public var configurablePermissions: [String: Bool]?

        public init(role: BoxContracts2.GroupMemberships.Request.Update.Role? = nil, configurablePermissions: [String: Bool]? = nil) {
            self.role = role
            self.configurablePermissions = configurablePermissions
        }
    }
}

extension BoxContracts2.GroupMemberships.Request.Create.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "member": .member
            case "admin": .admin
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .member: "member"
        case .admin: "admin"
        case .other(let value): value
        }
    }
}

extension BoxContracts2.GroupMemberships.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension BoxContracts2.GroupMemberships.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Group: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension BoxContracts2.GroupMemberships.Request.Create {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case member
        case admin
        case other(String)
    }
}

extension BoxContracts2.GroupMemberships.Request.Update.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "member": .member
            case "admin": .admin
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .member: "member"
        case .admin: "admin"
        case .other(let value): value
        }
    }
}

extension BoxContracts2.GroupMemberships.Request.Update {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case member
        case admin
        case other(String)
    }
}

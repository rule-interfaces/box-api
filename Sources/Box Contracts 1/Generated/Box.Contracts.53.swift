public import Box_Types
public import Box_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension BoxContracts1.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EmailAliases: EmailAliases.Interface, Sendable {
        public protocol Interface {
            func list(userId: String) async throws(Box.Failure) -> Box.EmailAliases
            func create(userId: String, _ request: BoxContracts1.Users.EmailAliases.Request.Create) async throws(Box.Failure) -> Box.EmailAlias
            func delete(userId: String, emailAliasId: String) async throws(Box.Failure)
        }
    }
}

extension BoxContracts1.Users.EmailAliases: HTTP.Interface {}

extension BoxContracts1.Users.EmailAliases.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/users"
        \.userId
        "email_aliases"
    }
}

extension BoxContracts1.Users.EmailAliases.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2.0/users"
        \.userId
        "email_aliases"
        HTTP.Body.json(BoxContracts1.Users.EmailAliases.Request.Create.self)
    }
}

extension BoxContracts1.Users.EmailAliases.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2.0/users"
        \.userId
        "email_aliases"
        \.emailAliasId
    }
}

extension BoxContracts1.Users.EmailAliases {
    public enum Request {}
}

extension BoxContracts1.Users.EmailAliases.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var email: String

        public init(email: String) {
            self.email = email
        }
    }
}

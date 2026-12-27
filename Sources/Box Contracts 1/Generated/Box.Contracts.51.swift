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
    public struct TerminateSessions: TerminateSessions.Interface, Sendable {
        public protocol Interface {
            func create(_ request: BoxContracts1.Users.TerminateSessions.Request.Create) async throws(Box.Failure) -> Box.SessionTerminationMessage
        }
    }
}

extension BoxContracts1.Users.TerminateSessions: HTTP.Interface {}

extension BoxContracts1.Users.TerminateSessions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2.0/users/terminate_sessions"
        HTTP.Body.json(BoxContracts1.Users.TerminateSessions.Request.Create.self)
    }
}

extension BoxContracts1.Users.TerminateSessions {
    public enum Request {}
}

extension BoxContracts1.Users.TerminateSessions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var userIds: [String]
        public var userLogins: [String]

        public init(userIds: [String], userLogins: [String]) {
            self.userIds = userIds
            self.userLogins = userLogins
        }
    }
}

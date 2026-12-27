public import Box_Types
public import Box_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension BoxContracts2.Groups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TerminateSessions: TerminateSessions.Interface, Sendable {
        public protocol Interface {
            func create(_ request: BoxContracts2.Groups.TerminateSessions.Request.Create) async throws(Box.Failure) -> Box.SessionTerminationMessage
        }
    }
}

extension BoxContracts2.Groups.TerminateSessions: HTTP.Interface {}

extension BoxContracts2.Groups.TerminateSessions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2.0/groups/terminate_sessions"
        HTTP.Body.json(BoxContracts2.Groups.TerminateSessions.Request.Create.self)
    }
}

extension BoxContracts2.Groups.TerminateSessions {
    public enum Request {}
}

extension BoxContracts2.Groups.TerminateSessions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var groupIds: [String]

        public init(groupIds: [String]) {
            self.groupIds = groupIds
        }
    }
}

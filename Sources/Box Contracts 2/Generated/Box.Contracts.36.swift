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
    public struct CollaborationWhitelistExemptTargets: CollaborationWhitelistExemptTargets.Interface, Sendable {
        public protocol Interface {
            func get(_ query: BoxContracts2.CollaborationWhitelistExemptTargets.Request.GetQuery) async throws(Box.Failure) -> Box.CollaborationAllowlistExemptTargets
            func create(_ request: BoxContracts2.CollaborationWhitelistExemptTargets.Request.Create) async throws(Box.Failure) -> Box.CollaborationAllowlistExemptTarget
            func get(collaborationWhitelistExemptTargetId: String) async throws(Box.Failure) -> Box.CollaborationAllowlistExemptTarget
            func delete(collaborationWhitelistExemptTargetId: String) async throws(Box.Failure)
        }
    }
}

extension BoxContracts2.CollaborationWhitelistExemptTargets: HTTP.Interface {}

extension BoxContracts2.CollaborationWhitelistExemptTargets.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/collaboration_whitelist_exempt_targets"
        HTTP.Query.form(BoxContracts2.CollaborationWhitelistExemptTargets.Request.GetQuery.self)
    }
}

extension BoxContracts2.CollaborationWhitelistExemptTargets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2.0/collaboration_whitelist_exempt_targets"
        HTTP.Body.json(BoxContracts2.CollaborationWhitelistExemptTargets.Request.Create.self)
    }
}

extension BoxContracts2.CollaborationWhitelistExemptTargets.GetCollaborationWhitelistExemptTargetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/collaboration_whitelist_exempt_targets"
        \.collaborationWhitelistExemptTargetId
    }
}

extension BoxContracts2.CollaborationWhitelistExemptTargets.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2.0/collaboration_whitelist_exempt_targets"
        \.collaborationWhitelistExemptTargetId
    }
}

extension BoxContracts2.CollaborationWhitelistExemptTargets {
    public enum Request {}
}

extension BoxContracts2.CollaborationWhitelistExemptTargets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var marker: String?
        public var limit: Int64?

        public init(marker: String? = nil, limit: Int64? = nil) {
            self.marker = marker
            self.limit = limit
        }
    }
}

extension BoxContracts2.CollaborationWhitelistExemptTargets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var user: BoxContracts2.CollaborationWhitelistExemptTargets.Request.Create.User

        public init(user: BoxContracts2.CollaborationWhitelistExemptTargets.Request.Create.User) {
            self.user = user
        }
    }
}

extension BoxContracts2.CollaborationWhitelistExemptTargets.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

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
    public struct Invites: Invites.Interface, Sendable {
        public protocol Interface {
            func create(_ query: BoxContracts2.Invites.Request.CreateQuery, _ request: BoxContracts2.Invites.Request.Create) async throws(Box.Failure) -> Box.Invite
            func get(inviteId: String, _ query: BoxContracts2.Invites.Request.GetQuery) async throws(Box.Failure) -> Box.Invite
        }
    }
}

extension BoxContracts2.Invites: HTTP.Interface {}

extension BoxContracts2.Invites.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2.0/invites"
        HTTP.Query.form(BoxContracts2.Invites.Request.CreateQuery.self)
        HTTP.Body.json(BoxContracts2.Invites.Request.Create.self)
    }
}

extension BoxContracts2.Invites.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/invites"
        \.inviteId
        HTTP.Query.form(BoxContracts2.Invites.Request.GetQuery.self)
    }
}

extension BoxContracts2.Invites {
    public enum Request {}
}

extension BoxContracts2.Invites.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: Box.Joined<String>?

        public init(fields: Box.Joined<String>? = nil) {
            self.fields = fields
        }
    }
}

extension BoxContracts2.Invites.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var enterprise: BoxContracts2.Invites.Request.Create.Enterprise
        public var actionableBy: BoxContracts2.Invites.Request.Create.ActionableBy
        public var isAutoRollInEnabled: Bool?

        public init(enterprise: BoxContracts2.Invites.Request.Create.Enterprise, actionableBy: BoxContracts2.Invites.Request.Create.ActionableBy, isAutoRollInEnabled: Bool? = nil) {
            self.enterprise = enterprise
            self.actionableBy = actionableBy
            self.isAutoRollInEnabled = isAutoRollInEnabled
        }
    }
}

extension BoxContracts2.Invites.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: Box.Joined<String>?

        public init(fields: Box.Joined<String>? = nil) {
            self.fields = fields
        }
    }
}

extension BoxContracts2.Invites.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Enterprise: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension BoxContracts2.Invites.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionableBy: Hashable, Sendable, JSON.Coded {
        public var login: String?

        public init(login: String? = nil) {
            self.login = login
        }
    }
}

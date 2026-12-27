public import Box_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension BoxContracts1.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Me: Me.Interface, Sendable {
        public protocol Interface {
            func get(_ query: BoxContracts1.Users.Me.Request.GetQuery) async throws(Box.Failure) -> Box.UserFull
        }
    }
}

extension BoxContracts1.Users.Me: HTTP.Interface {}

extension BoxContracts1.Users.Me.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/users/me"
        HTTP.Query.form(BoxContracts1.Users.Me.Request.GetQuery.self)
    }
}

extension BoxContracts1.Users.Me {
    public enum Request {}
}

extension BoxContracts1.Users.Me.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: Box.Joined<String>?

        public init(fields: Box.Joined<String>? = nil) {
            self.fields = fields
        }
    }
}

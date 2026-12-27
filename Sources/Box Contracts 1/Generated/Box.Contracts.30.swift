public import Box_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension BoxContracts1.Oauth2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Revoke: Revoke.Interface, Sendable {
        public protocol Interface {
            func create(_ request: BoxContracts1.Oauth2.Revoke.Request.Create) async throws(Box.Failure)
        }
    }
}

extension BoxContracts1.Oauth2.Revoke: HTTP.Interface {}

extension BoxContracts1.Oauth2.Revoke.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "oauth2/revoke"
        HTTP.Body.form(BoxContracts1.Oauth2.Revoke.Request.Create.self)
    }
}

extension BoxContracts1.Oauth2.Revoke {
    public enum Request {}
}

extension BoxContracts1.Oauth2.Revoke.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var clientId: String?
        public var clientSecret: String?
        public var token: String?

        public init(clientId: String? = nil, clientSecret: String? = nil, token: String? = nil) {
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.token = token
        }
    }
}

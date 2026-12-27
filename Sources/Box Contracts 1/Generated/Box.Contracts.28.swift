public import Box_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface

extension BoxContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Authorize: Authorize.Interface, Sendable {
        public protocol Interface {
            func get(_ query: BoxContracts1.Authorize.Request.GetQuery) async throws(Box.Failure) -> String
        }
    }
}

extension BoxContracts1.Authorize: HTTP.Interface {}

extension BoxContracts1.Authorize.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/oauth2/authorize"
        HTTP.Query.form(BoxContracts1.Authorize.Request.GetQuery.self)
        HTTP.Target.Origin("https://account.box.com")
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Text, Box.Failure.Refusal> {
        .init(HTTP.Reply.Text(), or: Box.Failure.refusal)
    }
}

extension BoxContracts1.Authorize {
    public enum Request {}
}

extension BoxContracts1.Authorize.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public let responseType: BoxContracts1.Authorize.Request.GetQuery.ResponseType
        public var clientId: String
        public var redirectUri: String?
        public var state: String?
        public var scope: String?

        public init(clientId: String, redirectUri: String? = nil, state: String? = nil, scope: String? = nil) {
            self.clientId = clientId
            self.redirectUri = redirectUri
            self.state = state
            self.scope = scope
            self.responseType = .code
        }

        private init(responseType: BoxContracts1.Authorize.Request.GetQuery.ResponseType, clientId: String, redirectUri: String?, state: String?, scope: String?) {
            self.responseType = responseType
            self.clientId = clientId
            self.redirectUri = redirectUri
            self.state = state
            self.scope = scope
        }
    }
}

extension BoxContracts1.Authorize.Request.GetQuery.ResponseType {
    public var description: String { rawValue }
}

extension BoxContracts1.Authorize.Request.GetQuery {
    public enum ResponseType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case code
    }
}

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

extension BoxContracts1.Oauth2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Token: Token.Interface, Sendable {
        public protocol Interface {
            func create(_ request: BoxContracts1.Oauth2.Token.Request.Create) async throws(Box.Failure) -> Box.AccessToken
        }
    }
}

extension BoxContracts1.Oauth2.Token: HTTP.Interface {}

extension BoxContracts1.Oauth2.Token.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "oauth2/token"
        HTTP.Body.form(BoxContracts1.Oauth2.Token.Request.Create.self)
    }
}

extension BoxContracts1.Oauth2.Token {
    public enum Request {}
}

extension BoxContracts1.Oauth2.Token.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var grantType: BoxContracts1.Oauth2.Token.Request.Create.GrantType
        public var clientId: String?
        public var clientSecret: String?
        public var code: String?
        public var refreshToken: String?
        public var assertion: String?
        public var subjectToken: String?
        public var subjectTokenType: String?
        public var actorToken: String?
        public var actorTokenType: String?
        public var scope: String?
        public var resource: String?
        public var boxSubjectType: BoxContracts1.Oauth2.Token.Request.Create.BoxSubjectType?
        public var boxSubjectId: String?
        public var boxSharedLink: String?

        public init(
            grantType: BoxContracts1.Oauth2.Token.Request.Create.GrantType,
            clientId: String? = nil,
            clientSecret: String? = nil,
            code: String? = nil,
            refreshToken: String? = nil,
            assertion: String? = nil,
            subjectToken: String? = nil,
            subjectTokenType: String? = nil,
            actorToken: String? = nil,
            actorTokenType: String? = nil,
            scope: String? = nil,
            resource: String? = nil,
            boxSubjectType: BoxContracts1.Oauth2.Token.Request.Create.BoxSubjectType? = nil,
            boxSubjectId: String? = nil,
            boxSharedLink: String? = nil
        ) {
            self.grantType = grantType
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.code = code
            self.refreshToken = refreshToken
            self.assertion = assertion
            self.subjectToken = subjectToken
            self.subjectTokenType = subjectTokenType
            self.actorToken = actorToken
            self.actorTokenType = actorTokenType
            self.scope = scope
            self.resource = resource
            self.boxSubjectType = boxSubjectType
            self.boxSubjectId = boxSubjectId
            self.boxSharedLink = boxSharedLink
        }
    }
}

extension BoxContracts1.Oauth2.Token.Request.Create.GrantType {
    public var description: String { rawValue }
}

extension BoxContracts1.Oauth2.Token.Request.Create.BoxSubjectType {
    public var description: String { rawValue }
}

extension BoxContracts1.Oauth2.Token.Request.Create {
    public enum GrantType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case authorizationCode = "authorization_code"
        case refreshToken = "refresh_token"
        case clientCredentials = "client_credentials"
        case urnIetfParamsOauthGrantTypeJwtBearer = "urn:ietf:params:oauth:grant-type:jwt-bearer"
        case urnIetfParamsOauthGrantTypeTokenExchange = "urn:ietf:params:oauth:grant-type:token-exchange"
    }
}

extension BoxContracts1.Oauth2.Token.Request.Create {
    public enum BoxSubjectType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case enterprise
        case user
    }
}

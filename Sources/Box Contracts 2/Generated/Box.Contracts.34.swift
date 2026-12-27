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
    public struct TermsOfServiceUserStatuses: TermsOfServiceUserStatuses.Interface, Sendable {
        public protocol Interface {
            func list(_ query: BoxContracts2.TermsOfServiceUserStatuses.Request.ListQuery) async throws(Box.Failure) -> Box.TermsOfServiceUserStatuses
            func create(_ request: BoxContracts2.TermsOfServiceUserStatuses.Request.Create) async throws(Box.Failure) -> Box.TermsOfServiceUserStatus
            func update(termsOfServiceUserStatusId: String, _ request: BoxContracts2.TermsOfServiceUserStatuses.Request.Update) async throws(Box.Failure) -> Box.TermsOfServiceUserStatus
        }
    }
}

extension BoxContracts2.TermsOfServiceUserStatuses: HTTP.Interface {}

extension BoxContracts2.TermsOfServiceUserStatuses.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/terms_of_service_user_statuses"
        HTTP.Query.form(BoxContracts2.TermsOfServiceUserStatuses.Request.ListQuery.self)
    }
}

extension BoxContracts2.TermsOfServiceUserStatuses.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2.0/terms_of_service_user_statuses"
        HTTP.Body.json(BoxContracts2.TermsOfServiceUserStatuses.Request.Create.self)
    }
}

extension BoxContracts2.TermsOfServiceUserStatuses.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2.0/terms_of_service_user_statuses"
        \.termsOfServiceUserStatusId
        HTTP.Body.json(BoxContracts2.TermsOfServiceUserStatuses.Request.Update.self)
    }
}

extension BoxContracts2.TermsOfServiceUserStatuses {
    public enum Request {}
}

extension BoxContracts2.TermsOfServiceUserStatuses.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var tosId: String
        public var userId: String?

        public init(tosId: String, userId: String? = nil) {
            self.tosId = tosId
            self.userId = userId
        }
    }
}

extension BoxContracts2.TermsOfServiceUserStatuses.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var tos: BoxContracts2.TermsOfServiceUserStatuses.Request.Create.Tos
        public var user: BoxContracts2.TermsOfServiceUserStatuses.Request.Create.User
        public var isAccepted: Bool

        public init(tos: BoxContracts2.TermsOfServiceUserStatuses.Request.Create.Tos, user: BoxContracts2.TermsOfServiceUserStatuses.Request.Create.User, isAccepted: Bool) {
            self.tos = tos
            self.user = user
            self.isAccepted = isAccepted
        }
    }
}

extension BoxContracts2.TermsOfServiceUserStatuses.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var isAccepted: Bool

        public init(isAccepted: Bool) {
            self.isAccepted = isAccepted
        }
    }
}

extension BoxContracts2.TermsOfServiceUserStatuses.Request.Create.Tos.TypeValue {
    public var description: String { rawValue }
}

extension BoxContracts2.TermsOfServiceUserStatuses.Request.Create.Tos {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case termsOfService = "terms_of_service"
    }
}

extension BoxContracts2.TermsOfServiceUserStatuses.Request.Create.User.TypeValue {
    public var description: String { rawValue }
}

extension BoxContracts2.TermsOfServiceUserStatuses.Request.Create.User {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension BoxContracts2.TermsOfServiceUserStatuses.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tos: Hashable, Sendable, JSON.Coded {
        public let type: BoxContracts2.TermsOfServiceUserStatuses.Request.Create.Tos.TypeValue
        public var id: String

        public init(id: String) {
            self.id = id
            self.type = .termsOfService
        }

        private init(type: BoxContracts2.TermsOfServiceUserStatuses.Request.Create.Tos.TypeValue, id: String) {
            self.type = type
            self.id = id
        }
    }
}

extension BoxContracts2.TermsOfServiceUserStatuses.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public let type: BoxContracts2.TermsOfServiceUserStatuses.Request.Create.User.TypeValue
        public var id: String

        public init(id: String) {
            self.id = id
            self.type = .user
        }

        private init(type: BoxContracts2.TermsOfServiceUserStatuses.Request.Create.User.TypeValue, id: String) {
            self.type = type
            self.id = id
        }
    }
}

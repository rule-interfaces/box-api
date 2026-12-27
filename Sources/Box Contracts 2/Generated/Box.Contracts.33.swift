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
    public struct TermsOfServices: TermsOfServices.Interface, Sendable {
        public protocol Interface {
            func list(_ query: BoxContracts2.TermsOfServices.Request.ListQuery) async throws(Box.Failure) -> Box.TermsOfServices
            func create(_ request: BoxContracts2.TermsOfServices.Request.Create) async throws(Box.Failure) -> Box.TermsOfService
            func get(termsOfServiceId: String) async throws(Box.Failure) -> Box.TermsOfService
            func update(termsOfServiceId: String, _ request: BoxContracts2.TermsOfServices.Request.Update) async throws(Box.Failure) -> Box.TermsOfService
        }
    }
}

extension BoxContracts2.TermsOfServices: HTTP.Interface {}

extension BoxContracts2.TermsOfServices.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/terms_of_services"
        HTTP.Query.form(BoxContracts2.TermsOfServices.Request.ListQuery.self)
    }
}

extension BoxContracts2.TermsOfServices.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2.0/terms_of_services"
        HTTP.Body.json(BoxContracts2.TermsOfServices.Request.Create.self)
    }
}

extension BoxContracts2.TermsOfServices.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/terms_of_services"
        \.termsOfServiceId
    }
}

extension BoxContracts2.TermsOfServices.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2.0/terms_of_services"
        \.termsOfServiceId
        HTTP.Body.json(BoxContracts2.TermsOfServices.Request.Update.self)
    }
}

extension BoxContracts2.TermsOfServices {
    public enum Request {}
}

extension BoxContracts2.TermsOfServices.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var tosType: BoxContracts2.TermsOfServices.Request.ListQuery.TosType?

        public init(tosType: BoxContracts2.TermsOfServices.Request.ListQuery.TosType? = nil) {
            self.tosType = tosType
        }
    }
}

extension BoxContracts2.TermsOfServices.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var status: BoxContracts2.TermsOfServices.Request.Create.Status
        public var text: String
        public var tosType: BoxContracts2.TermsOfServices.Request.Create.TosType?

        public init(status: BoxContracts2.TermsOfServices.Request.Create.Status, text: String, tosType: BoxContracts2.TermsOfServices.Request.Create.TosType? = nil) {
            self.status = status
            self.text = text
            self.tosType = tosType
        }
    }
}

extension BoxContracts2.TermsOfServices.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var status: BoxContracts2.TermsOfServices.Request.Update.Status
        public var text: String

        public init(status: BoxContracts2.TermsOfServices.Request.Update.Status, text: String) {
            self.status = status
            self.text = text
        }
    }
}

extension BoxContracts2.TermsOfServices.Request.ListQuery.TosType {
    public var description: String { rawValue }
}

extension BoxContracts2.TermsOfServices.Request.ListQuery {
    public enum TosType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case external
        case managed
    }
}

extension BoxContracts2.TermsOfServices.Request.Create.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension BoxContracts2.TermsOfServices.Request.Create.TosType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "external": .external
            case "managed": .managed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .external: "external"
        case .managed: "managed"
        case .other(let value): value
        }
    }
}

extension BoxContracts2.TermsOfServices.Request.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}

extension BoxContracts2.TermsOfServices.Request.Create {
    public enum TosType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case external
        case managed
        case other(String)
    }
}

extension BoxContracts2.TermsOfServices.Request.Update.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension BoxContracts2.TermsOfServices.Request.Update {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}

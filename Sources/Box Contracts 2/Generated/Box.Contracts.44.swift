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

extension BoxContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SignTemplates: SignTemplates.Interface, Sendable {
        public protocol Interface {
            func get(_ query: BoxContracts2.SignTemplates.Request.GetQuery) async throws(Box.Failure) -> Box.SignTemplates
            func get(templateId: String) async throws(Box.Failure) -> Box.SignTemplate
        }
    }
}

extension BoxContracts2.SignTemplates: HTTP.Interface {}

extension BoxContracts2.SignTemplates.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/sign_templates"
        HTTP.Query.form(BoxContracts2.SignTemplates.Request.GetQuery.self)
    }
}

extension BoxContracts2.SignTemplates.GetTemplateId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/sign_templates"
        \.templateId
    }
}

extension BoxContracts2.SignTemplates {
    public enum Request {}
}

extension BoxContracts2.SignTemplates.Request {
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

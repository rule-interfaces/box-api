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
import JSON

extension BoxContracts1.MetadataTemplates {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Enterprise: Enterprise.Interface, Sendable {
        public protocol Interface {
            func get(_ query: BoxContracts1.MetadataTemplates.Enterprise.Request.GetQuery) async throws(Box.Failure) -> Box.MetadataTemplates
        }
    }
}

extension BoxContracts1.MetadataTemplates.Enterprise: HTTP.Interface {}

extension BoxContracts1.MetadataTemplates.Enterprise.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/metadata_templates/enterprise"
        HTTP.Query.form(BoxContracts1.MetadataTemplates.Enterprise.Request.GetQuery.self)
    }
}

extension BoxContracts1.MetadataTemplates.Enterprise {
    public enum Request {}
}

extension BoxContracts1.MetadataTemplates.Enterprise.Request {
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

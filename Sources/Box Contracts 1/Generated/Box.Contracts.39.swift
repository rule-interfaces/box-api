public import Box_Types
public import Box_Types_1
public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
import JSON
import JSON_IETF_RFC_9562

extension BoxContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MetadataTemplates: MetadataTemplates.Interface, Sendable {
        public protocol Interface {
            var schema: BoxContracts1.MetadataTemplates.Schema { get }
            var global: BoxContracts1.MetadataTemplates.Global { get }
            var enterprise: BoxContracts1.MetadataTemplates.Enterprise { get }
            var fields: BoxContracts1.MetadataTemplates.Fields { get }
            func get(_ query: BoxContracts1.MetadataTemplates.Request.GetQuery) async throws(Box.Failure) -> Box.MetadataTemplates
            func get(templateId: String) async throws(Box.Failure) -> Box.MetadataTemplate
        }
    }
}

extension BoxContracts1.MetadataTemplates: HTTP.Interface {}

extension BoxContracts1.MetadataTemplates.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/metadata_templates"
        HTTP.Query.form(BoxContracts1.MetadataTemplates.Request.GetQuery.self)
    }
}

extension BoxContracts1.MetadataTemplates.GetTemplateId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("2.0/metadata_templates/enterprise", "2.0/metadata_templates/global")
        "2.0/metadata_templates"
        \.templateId
    }
}

extension BoxContracts1.MetadataTemplates {
    public enum Request {}
}

extension BoxContracts1.MetadataTemplates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var metadataInstanceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var marker: String?
        public var limit: Int64?

        public init(metadataInstanceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, marker: String? = nil, limit: Int64? = nil) {
            self.metadataInstanceId = metadataInstanceId
            self.marker = marker
            self.limit = limit
        }
    }
}

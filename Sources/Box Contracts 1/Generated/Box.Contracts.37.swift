public import Box_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension BoxContracts1.MetadataTemplates.Fields {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Options: Options.Interface, Sendable {
        public protocol Interface {
            func get(
                namespace: String,
                templateKey: String,
                fieldKey: String,
                _ query: BoxContracts1.MetadataTemplates.Fields.Options.Request.GetQuery
            ) async throws(Box.Failure) -> Box.MetadataTaxonomyNodes
        }
    }
}

extension BoxContracts1.MetadataTemplates.Fields.Options: HTTP.Interface {}

extension BoxContracts1.MetadataTemplates.Fields.Options.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/metadata_templates"
        \.namespace
        \.templateKey
        "fields"
        \.fieldKey
        "options"
        HTTP.Query.form(BoxContracts1.MetadataTemplates.Fields.Options.Request.GetQuery.self)
    }
}

extension BoxContracts1.MetadataTemplates.Fields.Options {
    public enum Request {}
}

extension BoxContracts1.MetadataTemplates.Fields.Options.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var level: [Int64]?
        public var parent: [String]?
        public var ancestor: [String]?
        public var query: String?
        @Named("include-total-result-count")
        public var includeTotalResultCount: Bool?
        @Named("only-selectable-options")
        public var onlySelectableOptions: Bool?
        public var marker: String?
        public var limit: Int64?

        public init(
            level: [Int64]? = nil,
            parent: [String]? = nil,
            ancestor: [String]? = nil,
            query: String? = nil,
            includeTotalResultCount: Bool? = nil,
            onlySelectableOptions: Bool? = nil,
            marker: String? = nil,
            limit: Int64? = nil
        ) {
            self.level = level
            self.parent = parent
            self.ancestor = ancestor
            self.query = query
            self.includeTotalResultCount = includeTotalResultCount
            self.onlySelectableOptions = onlySelectableOptions
            self.marker = marker
            self.limit = limit
        }
    }
}

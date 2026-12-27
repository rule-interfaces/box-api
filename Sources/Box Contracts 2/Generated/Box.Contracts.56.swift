public import Box_Types
public import Box_Types_1
import Coder_Macros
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

extension BoxContracts2.MetadataTaxonomies {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Nodes: Nodes.Interface, Sendable {
        public protocol Interface {
            func get(
                namespace: String,
                taxonomyKey: String,
                _ query: BoxContracts2.MetadataTaxonomies.Nodes.Request.GetNamespaceTaxonomyKeyQuery
            ) async throws(Box.Failure) -> Box.MetadataTaxonomyNodes
            func create(namespace: String, taxonomyKey: String, _ request: BoxContracts2.MetadataTaxonomies.Nodes.Request.Create) async throws(Box.Failure) -> Box.MetadataTaxonomyNode
            func get(namespace: String, taxonomyKey: String, nodeId: String) async throws(Box.Failure) -> Box.MetadataTaxonomyNode
            func update(namespace: String, taxonomyKey: String, nodeId: String, _ request: BoxContracts2.MetadataTaxonomies.Nodes.Request.Update) async throws(Box.Failure) -> Box.MetadataTaxonomyNode
            func delete(namespace: String, taxonomyKey: String, nodeId: String) async throws(Box.Failure)
        }
    }
}

extension BoxContracts2.MetadataTaxonomies.Nodes: HTTP.Interface {}

extension BoxContracts2.MetadataTaxonomies.Nodes.GetNamespaceTaxonomyKeyQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/metadata_taxonomies"
        \.namespace
        \.taxonomyKey
        "nodes"
        HTTP.Query.form(BoxContracts2.MetadataTaxonomies.Nodes.Request.GetNamespaceTaxonomyKeyQuery.self)
    }
}

extension BoxContracts2.MetadataTaxonomies.Nodes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2.0/metadata_taxonomies"
        \.namespace
        \.taxonomyKey
        "nodes"
        HTTP.Body.json(BoxContracts2.MetadataTaxonomies.Nodes.Request.Create.self)
    }
}

extension BoxContracts2.MetadataTaxonomies.Nodes.GetNamespaceTaxonomyKeyNodeId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/metadata_taxonomies"
        \.namespace
        \.taxonomyKey
        "nodes"
        \.nodeId
    }
}

extension BoxContracts2.MetadataTaxonomies.Nodes.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "2.0/metadata_taxonomies"
        \.namespace
        \.taxonomyKey
        "nodes"
        \.nodeId
        HTTP.Body.json(BoxContracts2.MetadataTaxonomies.Nodes.Request.Update.self)
    }
}

extension BoxContracts2.MetadataTaxonomies.Nodes.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2.0/metadata_taxonomies"
        \.namespace
        \.taxonomyKey
        "nodes"
        \.nodeId
    }
}

extension BoxContracts2.MetadataTaxonomies.Nodes {
    public enum Request {}
}

extension BoxContracts2.MetadataTaxonomies.Nodes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetNamespaceTaxonomyKeyQuery: Hashable, Sendable, Form.Coded {
        public var level: [Int64]?
        public var parent: [String]?
        public var ancestor: [String]?
        public var query: String?
        @Named("include-total-result-count")
        public var includeTotalResultCount: Bool?
        public var marker: String?
        public var limit: Int64?

        public init(level: [Int64]? = nil, parent: [String]? = nil, ancestor: [String]? = nil, query: String? = nil, includeTotalResultCount: Bool? = nil, marker: String? = nil, limit: Int64? = nil) {
            self.level = level
            self.parent = parent
            self.ancestor = ancestor
            self.query = query
            self.includeTotalResultCount = includeTotalResultCount
            self.marker = marker
            self.limit = limit
        }
    }
}

extension BoxContracts2.MetadataTaxonomies.Nodes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String
        public var level: Int64
        @Named("parentId")
        public var parentId: String?

        public init(displayName: String, level: Int64, parentId: String? = nil) {
            self.displayName = displayName
            self.level = level
            self.parentId = parentId
        }
    }
}

extension BoxContracts2.MetadataTaxonomies.Nodes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String?

        public init(displayName: String? = nil) {
            self.displayName = displayName
        }
    }
}

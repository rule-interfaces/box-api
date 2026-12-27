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

extension BoxContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MetadataTaxonomies: MetadataTaxonomies.Interface, Sendable {
        public protocol Interface {
            var levels: BoxContracts2.MetadataTaxonomies.Levels { get }
            var nodes: BoxContracts2.MetadataTaxonomies.Nodes { get }
            func create(_ request: BoxContracts2.MetadataTaxonomies.Request.Create) async throws(Box.Failure) -> Box.MetadataTaxonomy
            func get(namespace: String, _ query: BoxContracts2.MetadataTaxonomies.Request.GetNamespaceQuery) async throws(Box.Failure) -> Box.MetadataTaxonomies
            func get(namespace: String, taxonomyKey: String) async throws(Box.Failure) -> Box.MetadataTaxonomy
            func update(namespace: String, taxonomyKey: String, _ request: BoxContracts2.MetadataTaxonomies.Request.Update) async throws(Box.Failure) -> Box.MetadataTaxonomy
            func delete(namespace: String, taxonomyKey: String) async throws(Box.Failure)
            func levelsAppend(namespace: String, taxonomyKey: String, _ request: BoxContracts2.MetadataTaxonomies.Request.LevelsAppend) async throws(Box.Failure) -> Box.MetadataTaxonomyLevels
            func levelsTrim(namespace: String, taxonomyKey: String) async throws(Box.Failure) -> Box.MetadataTaxonomyLevels
        }
    }
}

extension BoxContracts2.MetadataTaxonomies: HTTP.Interface {}

extension BoxContracts2.MetadataTaxonomies.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2.0/metadata_taxonomies"
        HTTP.Body.json(BoxContracts2.MetadataTaxonomies.Request.Create.self)
    }
}

extension BoxContracts2.MetadataTaxonomies.GetNamespaceQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/metadata_taxonomies"
        \.namespace
        HTTP.Query.form(BoxContracts2.MetadataTaxonomies.Request.GetNamespaceQuery.self)
    }
}

extension BoxContracts2.MetadataTaxonomies.GetNamespaceTaxonomyKey: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/metadata_taxonomies"
        \.namespace
        \.taxonomyKey
    }
}

extension BoxContracts2.MetadataTaxonomies.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "2.0/metadata_taxonomies"
        \.namespace
        \.taxonomyKey
        HTTP.Body.json(BoxContracts2.MetadataTaxonomies.Request.Update.self)
    }
}

extension BoxContracts2.MetadataTaxonomies.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2.0/metadata_taxonomies"
        \.namespace
        \.taxonomyKey
    }
}

extension BoxContracts2.MetadataTaxonomies.LevelsAppend: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2.0/metadata_taxonomies"
        \.namespace
        \.taxonomyKey
        "levels:append"
        HTTP.Body.json(BoxContracts2.MetadataTaxonomies.Request.LevelsAppend.self)
    }
}

extension BoxContracts2.MetadataTaxonomies.LevelsTrim: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2.0/metadata_taxonomies"
        \.namespace
        \.taxonomyKey
        "levels:trim"
    }
}

extension BoxContracts2.MetadataTaxonomies {
    public enum Request {}
}

extension BoxContracts2.MetadataTaxonomies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String
        public var namespace: String
        public var key: String?

        public init(displayName: String, namespace: String, key: String? = nil) {
            self.displayName = displayName
            self.namespace = namespace
            self.key = key
        }
    }
}

extension BoxContracts2.MetadataTaxonomies.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetNamespaceQuery: Hashable, Sendable, Form.Coded {
        public var marker: String?
        public var limit: Int64?

        public init(marker: String? = nil, limit: Int64? = nil) {
            self.marker = marker
            self.limit = limit
        }
    }
}

extension BoxContracts2.MetadataTaxonomies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String

        public init(displayName: String) {
            self.displayName = displayName
        }
    }
}

extension BoxContracts2.MetadataTaxonomies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LevelsAppend: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String
        public var description: String?

        public init(displayName: String, description: String? = nil) {
            self.displayName = displayName
            self.description = description
        }
    }
}

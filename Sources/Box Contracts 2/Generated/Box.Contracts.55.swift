public import Box_Types
public import Box_Types_1
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension BoxContracts2.MetadataTaxonomies {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Levels: Levels.Interface, Sendable {
        public protocol Interface {
            func create(namespace: String, taxonomyKey: String, _ request: [Box.MetadataTaxonomyLevel]) async throws(Box.Failure) -> Box.MetadataTaxonomyLevels
            func update(
                namespace: String,
                taxonomyKey: String,
                levelIndex: Int64,
                _ request: BoxContracts2.MetadataTaxonomies.Levels.Request.Update
            ) async throws(Box.Failure) -> Box.MetadataTaxonomyLevel
        }
    }
}

extension BoxContracts2.MetadataTaxonomies.Levels: HTTP.Interface {}

extension BoxContracts2.MetadataTaxonomies.Levels.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2.0/metadata_taxonomies"
        \.namespace
        \.taxonomyKey
        "levels"
        HTTP.Body.json([Box.MetadataTaxonomyLevel].self)
    }
}

extension BoxContracts2.MetadataTaxonomies.Levels.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "2.0/metadata_taxonomies"
        \.namespace
        \.taxonomyKey
        "levels"
        \.levelIndex
        HTTP.Body.json(BoxContracts2.MetadataTaxonomies.Levels.Request.Update.self)
    }
}

extension BoxContracts2.MetadataTaxonomies.Levels {
    public enum Request {}
}

extension BoxContracts2.MetadataTaxonomies.Levels.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String
        public var description: String?

        public init(displayName: String, description: String? = nil) {
            self.displayName = displayName
            self.description = description
        }
    }
}

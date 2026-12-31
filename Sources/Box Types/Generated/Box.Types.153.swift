import Coder_Macros
public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetadataTaxonomy: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("displayName")
        public var displayName: String
        public var namespace: String
        public var key: String?
        public var levels: [Box.MetadataTaxonomyLevel]?

        public init(id: String, displayName: String, namespace: String, key: String? = nil, levels: [Box.MetadataTaxonomyLevel]? = nil) {
            self.id = id
            self.displayName = displayName
            self.namespace = namespace
            self.key = key
            self.levels = levels
        }
    }
}

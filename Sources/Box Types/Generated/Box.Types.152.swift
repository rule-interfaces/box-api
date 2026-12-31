import Coder_Macros
public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetadataTaxonomyNode: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("displayName")
        public var displayName: String
        public var level: Int64
        @Named("parentId")
        public var parentId: String?
        @Named("nodePath")
        public var nodePath: [String]?
        public var ancestors: [Box.MetadataTaxonomyAncestor]?

        public init(id: String, displayName: String, level: Int64, parentId: String? = nil, nodePath: [String]? = nil, ancestors: [Box.MetadataTaxonomyAncestor]? = nil) {
            self.id = id
            self.displayName = displayName
            self.level = level
            self.parentId = parentId
            self.nodePath = nodePath
            self.ancestors = ancestors
        }
    }
}

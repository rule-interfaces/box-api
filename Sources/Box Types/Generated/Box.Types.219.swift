import Coder_Macros
public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetadataTaxonomyAncestor: Hashable, Sendable, JSON.Coded {
        public var id: String?
        @Named("displayName")
        public var displayName: String?
        public var level: Int64?

        public init(id: String? = nil, displayName: String? = nil, level: Int64? = nil) {
            self.id = id
            self.displayName = displayName
            self.level = level
        }
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetadataTaxonomyLevel: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String?
        public var description: String?
        public var level: Int32?

        public init(displayName: String? = nil, description: String? = nil, level: Int32? = nil) {
            self.displayName = displayName
            self.description = description
            self.level = level
        }
    }
}

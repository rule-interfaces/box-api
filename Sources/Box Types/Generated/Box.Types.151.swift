public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetadataTaxonomyLevels: Hashable, Sendable, JSON.Coded {
        public var entries: [Box.MetadataTaxonomyLevel]?

        public init(entries: [Box.MetadataTaxonomyLevel]? = nil) {
            self.entries = entries
        }
    }
}

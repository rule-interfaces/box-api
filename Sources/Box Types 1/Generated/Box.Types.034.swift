public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailAliases: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64?
        public var entries: [Box.EmailAlias]?

        public init(totalCount: Int64? = nil, entries: [Box.EmailAlias]? = nil) {
            self.totalCount = totalCount
            self.entries = entries
        }
    }
}

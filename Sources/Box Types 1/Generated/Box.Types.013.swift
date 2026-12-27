public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadatas: Hashable, Sendable, JSON.Coded {
        public var entries: [Box.Metadata]?
        public var limit: Int64?

        public init(entries: [Box.Metadata]? = nil, limit: Int64? = nil) {
            self.entries = entries
            self.limit = limit
        }
    }
}

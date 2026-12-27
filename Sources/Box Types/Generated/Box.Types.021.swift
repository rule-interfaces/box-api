public import Box_Types_1
public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CollaborationsOffsetPaginated: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64?
        public var limit: Int64?
        public var offset: Int64?
        public var entries: [Box.Collaboration]?

        public init(totalCount: Int64? = nil, limit: Int64? = nil, offset: Int64? = nil, entries: [Box.Collaboration]? = nil) {
            self.totalCount = totalCount
            self.limit = limit
            self.offset = offset
            self.entries = entries
        }
    }
}

public import Box_Types_1
public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tasks: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64?
        public var entries: [Box.Task]?

        public init(totalCount: Int64? = nil, entries: [Box.Task]? = nil) {
            self.totalCount = totalCount
            self.entries = entries
        }
    }
}

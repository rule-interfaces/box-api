public import Box_Types_1
public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Files: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64?
        public var entries: [Box.FileFull]?

        public init(totalCount: Int64? = nil, entries: [Box.FileFull]? = nil) {
            self.totalCount = totalCount
            self.entries = entries
        }
    }
}

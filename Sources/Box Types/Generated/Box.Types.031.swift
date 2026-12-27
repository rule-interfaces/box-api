public import Box_Types_1
public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetentionPolicyAssignments: Hashable, Sendable, JSON.Coded {
        public var entries: [Box.RetentionPolicyAssignment]?
        public var limit: Int64?
        public var nextMarker: String?

        public init(entries: [Box.RetentionPolicyAssignment]? = nil, limit: Int64? = nil, nextMarker: String? = nil) {
            self.entries = entries
            self.limit = limit
            self.nextMarker = nextMarker
        }
    }
}

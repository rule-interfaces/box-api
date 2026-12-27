public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CollaborationAllowlistExemptTargets: Hashable, Sendable, JSON.Coded {
        public var limit: Int64?
        public var nextMarker: String?
        public var prevMarker: String?
        public var entries: [Box.CollaborationAllowlistExemptTarget]?

        public init(limit: Int64? = nil, nextMarker: String? = nil, prevMarker: String? = nil, entries: [Box.CollaborationAllowlistExemptTarget]? = nil) {
            self.limit = limit
            self.nextMarker = nextMarker
            self.prevMarker = prevMarker
            self.entries = entries
        }
    }
}

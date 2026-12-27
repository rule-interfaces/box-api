public import Box_Types_1
public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShieldInformationBarrierSegmentRestrictions: Hashable, Sendable, JSON.Coded {
        public var limit: Int64?
        public var nextMarker: String?
        public var entries: [Box.ShieldInformationBarrierSegmentRestriction]?

        public init(limit: Int64? = nil, nextMarker: String? = nil, entries: [Box.ShieldInformationBarrierSegmentRestriction]? = nil) {
            self.limit = limit
            self.nextMarker = nextMarker
            self.entries = entries
        }
    }
}

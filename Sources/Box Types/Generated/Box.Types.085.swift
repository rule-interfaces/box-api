public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShieldInformationBarriers: Hashable, Sendable, JSON.Coded {
        public var limit: Int64?
        public var nextMarker: String?
        public var entries: [Box.ShieldInformationBarrier]?

        public init(limit: Int64? = nil, nextMarker: String? = nil, entries: [Box.ShieldInformationBarrier]? = nil) {
            self.limit = limit
            self.nextMarker = nextMarker
            self.entries = entries
        }
    }
}

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnterpriseBase: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: String?

        public init(id: String? = nil, type: String? = nil) {
            self.id = id
            self.type = type
        }
    }
}

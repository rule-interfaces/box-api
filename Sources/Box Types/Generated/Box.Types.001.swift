public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppItemAssociations: Hashable, Sendable, JSON.Coded {
        public var limit: Int64?
        public var nextMarker: String?
        public var prevMarker: String?
        public var entries: [Box.AppItemAssociation]?

        public init(limit: Int64? = nil, nextMarker: String? = nil, prevMarker: String? = nil, entries: [Box.AppItemAssociation]? = nil) {
            self.limit = limit
            self.nextMarker = nextMarker
            self.prevMarker = prevMarker
            self.entries = entries
        }
    }
}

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

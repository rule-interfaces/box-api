public import Box_Types_1
public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetadataQueryResults: Hashable, Sendable, JSON.Coded {
        public var entries: [Box.MetadataQueryResultItem]?
        public var limit: Int64?
        public var nextMarker: String?

        public init(entries: [Box.MetadataQueryResultItem]? = nil, limit: Int64? = nil, nextMarker: String? = nil) {
            self.entries = entries
            self.limit = limit
            self.nextMarker = nextMarker
        }
    }
}

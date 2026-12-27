public import Box_Types_1
public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileVersionRetentions: Hashable, Sendable, JSON.Coded {
        public var limit: Int64?
        public var nextMarker: String?
        public var prevMarker: String?
        public var entries: [Box.FileVersionRetention]?

        public init(limit: Int64? = nil, nextMarker: String? = nil, prevMarker: String? = nil, entries: [Box.FileVersionRetention]? = nil) {
            self.limit = limit
            self.nextMarker = nextMarker
            self.prevMarker = prevMarker
            self.entries = entries
        }
    }
}

public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FolderLocks: Hashable, Sendable, JSON.Coded {
        public var entries: [Box.FolderLock]?
        public var limit: String?
        public var nextMarker: String?

        public init(entries: [Box.FolderLock]? = nil, limit: String? = nil, nextMarker: String? = nil) {
            self.entries = entries
            self.limit = limit
            self.nextMarker = nextMarker
        }
    }
}

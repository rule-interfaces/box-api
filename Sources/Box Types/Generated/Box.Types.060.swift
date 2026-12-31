public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimeServers: Hashable, Sendable, JSON.Coded {
        public var chunkSize: Int64?
        public var entries: [Box.RealtimeServer]?

        public init(chunkSize: Int64? = nil, entries: [Box.RealtimeServer]? = nil) {
            self.chunkSize = chunkSize
            self.entries = entries
        }
    }
}

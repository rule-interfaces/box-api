public import Box_Types_1
public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiMultipleAgentResponse: Hashable, Sendable, JSON.Coded {
        public var entries: [Box.AiSingleAgentResponseFull]
        public var limit: Int64?
        public var nextMarker: String?
        public var prevMarker: String?

        public init(entries: [Box.AiSingleAgentResponseFull], limit: Int64? = nil, nextMarker: String? = nil, prevMarker: String? = nil) {
            self.entries = entries
            self.limit = limit
            self.nextMarker = nextMarker
            self.prevMarker = prevMarker
        }
    }
}

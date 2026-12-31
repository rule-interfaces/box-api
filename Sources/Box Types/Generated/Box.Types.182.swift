public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimeServer: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var url: String?
        public var ttl: String?
        public var maxRetries: String?
        public var retryTimeout: Int64?

        public init(type: String? = nil, url: String? = nil, ttl: String? = nil, maxRetries: String? = nil, retryTimeout: Int64? = nil) {
            self.type = type
            self.url = url
            self.ttl = ttl
            self.maxRetries = maxRetries
            self.retryTimeout = retryTimeout
        }
    }
}

public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrackingCode: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var name: String?
        public var value: String?

        public init(type: String? = nil, name: String? = nil, value: String? = nil) {
            self.type = type
            self.name = name
            self.value = value
        }
    }
}

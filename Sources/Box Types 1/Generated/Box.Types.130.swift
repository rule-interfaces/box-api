public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignRequestSignerAttachment: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?

        public init(id: String? = nil, name: String? = nil) {
            self.id = id
            self.name = name
        }
    }
}

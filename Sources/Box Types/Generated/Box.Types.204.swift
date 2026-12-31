public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiCitation: Hashable, Sendable, JSON.Coded {
        public var content: String?
        public var id: String?
        public var type: String?
        public var name: String?

        public init(content: String? = nil, id: String? = nil, type: String? = nil, name: String? = nil) {
            self.content = content
            self.id = id
            self.type = type
            self.name = name
        }
    }
}

public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiAgentReference: Hashable, Sendable, JSON.Coded {
        public let type: Box.AiAgentReference.TypeValue
        public var id: String

        public init(id: String) {
            self.id = id
            self.type = .aiAgentId
        }

        private init(type: Box.AiAgentReference.TypeValue, id: String) {
            self.type = type
            self.id = id
        }
    }
}

extension Box.AiAgentReference.TypeValue {
    public var description: String { rawValue }
}

extension Box.AiAgentReference {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case aiAgentId = "ai_agent_id"
    }
}

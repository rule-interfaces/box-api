public import JSON

extension Box {
    public enum AiExtractStructuredAgent: Hashable, Sendable, JSON.Coded {
        indirect case aiAgentReference(Box.AiAgentReference)
        indirect case aiAgentExtractStructured(Box.AiAgentExtractStructured)
        case other(JSON)
    }
}

extension Box.AiExtractStructuredAgent {
    public static var coder: Box.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("ai_agent_id") { return .aiAgentReference(try Box.AiAgentReference.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ai_agent_extract_structured") { return .aiAgentExtractStructured(try Box.AiAgentExtractStructured.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .aiAgentReference(let value): try Box.AiAgentReference.coder.json(value)
                case .aiAgentExtractStructured(let value): try Box.AiAgentExtractStructured.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

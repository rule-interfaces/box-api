public import JSON

extension Box {
    public enum AiExtractAgent: Hashable, Sendable, JSON.Coded {
        indirect case aiAgentReference(Box.AiAgentReference)
        indirect case aiAgentExtract(Box.AiAgentExtract)
        case other(JSON)
    }
}

extension Box.AiExtractAgent {
    public static var coder: Box.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("ai_agent_id") { return .aiAgentReference(try Box.AiAgentReference.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ai_agent_extract") { return .aiAgentExtract(try Box.AiAgentExtract.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .aiAgentReference(let value): try Box.AiAgentReference.coder.json(value)
                case .aiAgentExtract(let value): try Box.AiAgentExtract.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

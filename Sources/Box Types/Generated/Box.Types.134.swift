public import JSON

extension Box {
    public enum AiTextGenAgent: Hashable, Sendable, JSON.Coded {
        indirect case aiAgentReference(Box.AiAgentReference)
        indirect case aiAgentTextGen(Box.AiAgentTextGen)
        case other(JSON)
    }
}

extension Box.AiTextGenAgent {
    public static var coder: Box.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("ai_agent_id") { return .aiAgentReference(try Box.AiAgentReference.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ai_agent_text_gen") { return .aiAgentTextGen(try Box.AiAgentTextGen.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .aiAgentReference(let value): try Box.AiAgentReference.coder.json(value)
                case .aiAgentTextGen(let value): try Box.AiAgentTextGen.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

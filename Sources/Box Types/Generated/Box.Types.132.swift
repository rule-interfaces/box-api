public import JSON

extension Box {
    public enum AiAskAgent: Hashable, Sendable, JSON.Coded {
        indirect case aiAgentReference(Box.AiAgentReference)
        indirect case aiAgentAsk(Box.AiAgentAsk)
        case other(JSON)
    }
}

extension Box.AiAskAgent {
    public static var coder: Box.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("ai_agent_id") { return .aiAgentReference(try Box.AiAgentReference.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ai_agent_ask") { return .aiAgentAsk(try Box.AiAgentAsk.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .aiAgentReference(let value): try Box.AiAgentReference.coder.json(value)
                case .aiAgentAsk(let value): try Box.AiAgentAsk.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

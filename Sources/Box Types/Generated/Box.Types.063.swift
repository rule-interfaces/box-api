public import Box_Types_1
public import JSON

extension Box {
    public enum AiAgent: Hashable, Sendable, JSON.Coded {
        indirect case aiAgentAsk(Box.AiAgentAsk)
        indirect case aiAgentTextGen(Box.AiAgentTextGen)
        indirect case aiAgentExtract(Box.AiAgentExtract)
        indirect case aiAgentExtractStructured(Box.AiAgentExtractStructured)
        case other(JSON)
    }
}

extension Box.AiAgent {
    public static var coder: Box.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("ai_agent_ask") { return .aiAgentAsk(try Box.AiAgentAsk.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ai_agent_text_gen") { return .aiAgentTextGen(try Box.AiAgentTextGen.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ai_agent_extract") { return .aiAgentExtract(try Box.AiAgentExtract.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ai_agent_extract_structured") { return .aiAgentExtractStructured(try Box.AiAgentExtractStructured.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .aiAgentAsk(let value): try Box.AiAgentAsk.coder.json(value)
                case .aiAgentTextGen(let value): try Box.AiAgentTextGen.coder.json(value)
                case .aiAgentExtract(let value): try Box.AiAgentExtract.coder.json(value)
                case .aiAgentExtractStructured(let value): try Box.AiAgentExtractStructured.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

public import Box_Types
public import Box_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension BoxContracts2.Ai {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Extract: Extract.Interface, Sendable {
        public protocol Interface {
            func create(_ request: BoxContracts2.Ai.Extract.Request.Create) async throws(Box.Failure) -> Box.AiResponse
        }
    }
}

extension BoxContracts2.Ai.Extract: HTTP.Interface {}

extension BoxContracts2.Ai.Extract.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2.0/ai/extract"
        HTTP.Body.json(BoxContracts2.Ai.Extract.Request.Create.self)
    }
}

extension BoxContracts2.Ai.Extract {
    public enum Request {}
}

extension BoxContracts2.Ai.Extract.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var prompt: String
        public var items: [Box.AiItemBase]
        public var aiAgent: BoxContracts2.Ai.Extract.Request.Create.AiAgent?

        public init(prompt: String, items: [Box.AiItemBase], aiAgent: BoxContracts2.Ai.Extract.Request.Create.AiAgent? = nil) {
            self.prompt = prompt
            self.items = items
            self.aiAgent = aiAgent
        }
    }
}

extension BoxContracts2.Ai.Extract.Request.Create.AiAgent {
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

extension BoxContracts2.Ai.Extract.Request.Create {
    public enum AiAgent: Hashable, Sendable, JSON.Coded {
        indirect case aiAgentReference(Box.AiAgentReference)
        indirect case aiAgentExtract(Box.AiAgentExtract)
        case other(JSON)
    }
}

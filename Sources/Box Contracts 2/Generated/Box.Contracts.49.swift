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
    public struct TextGen: TextGen.Interface, Sendable {
        public protocol Interface {
            func create(_ request: BoxContracts2.Ai.TextGen.Request.Create) async throws(Box.Failure) -> Box.AiResponse
        }
    }
}

extension BoxContracts2.Ai.TextGen: HTTP.Interface {}

extension BoxContracts2.Ai.TextGen.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2.0/ai/text_gen"
        HTTP.Body.json(BoxContracts2.Ai.TextGen.Request.Create.self)
    }
}

extension BoxContracts2.Ai.TextGen {
    public enum Request {}
}

extension BoxContracts2.Ai.TextGen.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var prompt: String
        public var items: [BoxContracts2.Ai.TextGen.Request.Create.Items]
        public var dialogueHistory: [Box.AiDialogueHistory]?
        public var aiAgent: BoxContracts2.Ai.TextGen.Request.Create.AiAgent?

        public init(
            prompt: String,
            items: [BoxContracts2.Ai.TextGen.Request.Create.Items],
            dialogueHistory: [Box.AiDialogueHistory]? = nil,
            aiAgent: BoxContracts2.Ai.TextGen.Request.Create.AiAgent? = nil
        ) {
            self.prompt = prompt
            self.items = items
            self.dialogueHistory = dialogueHistory
            self.aiAgent = aiAgent
        }
    }
}

extension BoxContracts2.Ai.TextGen.Request.Create.Items.TypeValue {
    public var description: String { rawValue }
}

extension BoxContracts2.Ai.TextGen.Request.Create.Items {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case file
    }
}

extension BoxContracts2.Ai.TextGen.Request.Create.AiAgent {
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

extension BoxContracts2.Ai.TextGen.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: BoxContracts2.Ai.TextGen.Request.Create.Items.TypeValue
        public var content: String?

        public init(id: String, content: String? = nil) {
            self.id = id
            self.content = content
            self.type = .file
        }

        private init(id: String, type: BoxContracts2.Ai.TextGen.Request.Create.Items.TypeValue, content: String?) {
            self.id = id
            self.type = type
            self.content = content
        }
    }
}

extension BoxContracts2.Ai.TextGen.Request.Create {
    public enum AiAgent: Hashable, Sendable, JSON.Coded {
        indirect case aiAgentReference(Box.AiAgentReference)
        indirect case aiAgentTextGen(Box.AiAgentTextGen)
        case other(JSON)
    }
}

public import Box_Types
public import Box_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension BoxContracts2.Ai {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ask: Ask.Interface, Sendable {
        public protocol Interface {
            func create(_ request: BoxContracts2.Ai.Ask.Request.Create) async throws(Box.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Box.AiResponseFull?>
        }
    }
}

extension BoxContracts2.Ai.Ask: HTTP.Interface {}

extension BoxContracts2.Ai.Ask.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2.0/ai/ask"
        HTTP.Body.json(BoxContracts2.Ai.Ask.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Optional<HTTP.Reply.JSON<Box.AiResponseFull.Codec>>>, Box.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Optional(HTTP.Reply.JSON(Box.AiResponseFull.coder))), or: Box.Failure.refusal)
    }
}

extension BoxContracts2.Ai.Ask {
    public enum Request {}
}

extension BoxContracts2.Ai.Ask.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var mode: BoxContracts2.Ai.Ask.Request.Create.Mode
        public var prompt: String
        public var items: [Box.AiItemAsk]
        public var dialogueHistory: [Box.AiDialogueHistory]?
        public var includeCitations: Bool?
        public var aiAgent: BoxContracts2.Ai.Ask.Request.Create.AiAgent?

        public init(
            mode: BoxContracts2.Ai.Ask.Request.Create.Mode,
            prompt: String,
            items: [Box.AiItemAsk],
            dialogueHistory: [Box.AiDialogueHistory]? = nil,
            includeCitations: Bool? = nil,
            aiAgent: BoxContracts2.Ai.Ask.Request.Create.AiAgent? = nil
        ) {
            self.mode = mode
            self.prompt = prompt
            self.items = items
            self.dialogueHistory = dialogueHistory
            self.includeCitations = includeCitations
            self.aiAgent = aiAgent
        }
    }
}

extension BoxContracts2.Ai.Ask.Request.Create.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "multiple_item_qa": .multipleItemQa
            case "single_item_qa": .singleItemQa
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .multipleItemQa: "multiple_item_qa"
        case .singleItemQa: "single_item_qa"
        case .other(let value): value
        }
    }
}

extension BoxContracts2.Ai.Ask.Request.Create.AiAgent {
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

extension BoxContracts2.Ai.Ask.Request.Create {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case multipleItemQa
        case singleItemQa
        case other(String)
    }
}

extension BoxContracts2.Ai.Ask.Request.Create {
    public enum AiAgent: Hashable, Sendable, JSON.Coded {
        indirect case aiAgentReference(Box.AiAgentReference)
        indirect case aiAgentAsk(Box.AiAgentAsk)
        case other(JSON)
    }
}

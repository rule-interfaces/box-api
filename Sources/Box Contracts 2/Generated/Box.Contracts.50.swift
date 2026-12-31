public import Box_Types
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
        public var aiAgent: Box.AiExtractAgent?

        public init(prompt: String, items: [Box.AiItemBase], aiAgent: Box.AiExtractAgent? = nil) {
            self.prompt = prompt
            self.items = items
            self.aiAgent = aiAgent
        }
    }
}

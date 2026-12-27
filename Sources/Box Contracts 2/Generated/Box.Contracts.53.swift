public import Box_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension BoxContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AiAgentDefault: AiAgentDefault.Interface, Sendable {
        public protocol Interface {
            func get(_ query: BoxContracts2.AiAgentDefault.Request.GetQuery) async throws(Box.Failure) -> Box.AiAgent
        }
    }
}

extension BoxContracts2.AiAgentDefault: HTTP.Interface {}

extension BoxContracts2.AiAgentDefault.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/ai_agent_default"
        HTTP.Query.form(BoxContracts2.AiAgentDefault.Request.GetQuery.self)
    }
}

extension BoxContracts2.AiAgentDefault {
    public enum Request {}
}

extension BoxContracts2.AiAgentDefault.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var mode: BoxContracts2.AiAgentDefault.Request.GetQuery.Mode
        public var language: String?
        public var model: String?

        public init(mode: BoxContracts2.AiAgentDefault.Request.GetQuery.Mode, language: String? = nil, model: String? = nil) {
            self.mode = mode
            self.language = language
            self.model = model
        }
    }
}

extension BoxContracts2.AiAgentDefault.Request.GetQuery.Mode {
    public var description: String { rawValue }
}

extension BoxContracts2.AiAgentDefault.Request.GetQuery {
    public enum Mode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ask
        case textGen = "text_gen"
        case extract
        case extractStructured = "extract_structured"
    }
}

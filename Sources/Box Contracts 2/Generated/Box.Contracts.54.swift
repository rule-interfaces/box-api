public import Box_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension BoxContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AiAgents: AiAgents.Interface, Sendable {
        public protocol Interface {
            func get(_ query: BoxContracts2.AiAgents.Request.GetQuery) async throws(Box.Failure) -> Box.AiMultipleAgentResponse
            func create(_ request: BoxContracts2.AiAgents.Request.Create) async throws(Box.Failure) -> Box.AiSingleAgentResponseFull
            func get(agentId: String, _ query: BoxContracts2.AiAgents.Request.GetAgentIdQuery) async throws(Box.Failure) -> Box.AiSingleAgentResponseFull
            func update(agentId: String, _ request: BoxContracts2.AiAgents.Request.Update) async throws(Box.Failure) -> Box.AiSingleAgentResponseFull
            func delete(agentId: String) async throws(Box.Failure)
        }
    }
}

extension BoxContracts2.AiAgents: HTTP.Interface {}

extension BoxContracts2.AiAgents.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/ai_agents"
        HTTP.Query.form(BoxContracts2.AiAgents.Request.GetQuery.self)
    }
}

extension BoxContracts2.AiAgents.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2.0/ai_agents"
        HTTP.Body.json(BoxContracts2.AiAgents.Request.Create.self)
    }
}

extension BoxContracts2.AiAgents.GetAgentId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/ai_agents"
        \.agentId
        HTTP.Query.form(BoxContracts2.AiAgents.Request.GetAgentIdQuery.self)
    }
}

extension BoxContracts2.AiAgents.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2.0/ai_agents"
        \.agentId
        HTTP.Body.json(BoxContracts2.AiAgents.Request.Update.self)
    }
}

extension BoxContracts2.AiAgents.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2.0/ai_agents"
        \.agentId
    }
}

extension BoxContracts2.AiAgents {
    public enum Request {}
}

extension BoxContracts2.AiAgents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var mode: Box.Joined<String>?
        public var fields: Box.Joined<String>?
        public var agentState: Box.Joined<String>?
        public var includeBoxDefault: Bool?
        public var marker: String?
        public var limit: Int64?

        public init(
            mode: Box.Joined<String>? = nil,
            fields: Box.Joined<String>? = nil,
            agentState: Box.Joined<String>? = nil,
            includeBoxDefault: Bool? = nil,
            marker: String? = nil,
            limit: Int64? = nil
        ) {
            self.mode = mode
            self.fields = fields
            self.agentState = agentState
            self.includeBoxDefault = includeBoxDefault
            self.marker = marker
            self.limit = limit
        }
    }
}

extension BoxContracts2.AiAgents.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public let type: BoxContracts2.AiAgents.Request.Create.TypeValue
        public var name: String
        public var accessState: String
        public var iconReference: String?
        public var allowedEntities: [Box.AiAgentAllowedEntity]?
        public var ask: Box.AiStudioAgentAsk?
        public var textGen: Box.AiStudioAgentTextGen?
        public var extract: Box.AiStudioAgentExtract?

        @inline(never)
        public init(
            name: String,
            accessState: String,
            iconReference: String? = nil,
            allowedEntities: [Box.AiAgentAllowedEntity]? = nil,
            ask: Box.AiStudioAgentAsk? = nil,
            textGen: Box.AiStudioAgentTextGen? = nil,
            extract: Box.AiStudioAgentExtract? = nil
        ) {
            self.name = name
            self.accessState = accessState
            self.iconReference = iconReference
            self.allowedEntities = allowedEntities
            self.ask = ask
            self.textGen = textGen
            self.extract = extract
            self.type = .aiAgent
        }

        private init(
            type: BoxContracts2.AiAgents.Request.Create.TypeValue,
            name: String,
            accessState: String,
            iconReference: String?,
            allowedEntities: [Box.AiAgentAllowedEntity]?,
            ask: Box.AiStudioAgentAsk?,
            textGen: Box.AiStudioAgentTextGen?,
            extract: Box.AiStudioAgentExtract?
        ) {
            self.type = type
            self.name = name
            self.accessState = accessState
            self.iconReference = iconReference
            self.allowedEntities = allowedEntities
            self.ask = ask
            self.textGen = textGen
            self.extract = extract
        }
    }
}

extension BoxContracts2.AiAgents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAgentIdQuery: Hashable, Sendable, Form.Coded {
        public var fields: Box.Joined<String>?

        public init(fields: Box.Joined<String>? = nil) {
            self.fields = fields
        }
    }
}

extension BoxContracts2.AiAgents.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public let type: BoxContracts2.AiAgents.Request.Update.TypeValue
        public var name: String
        public var accessState: String
        public var iconReference: String?
        public var allowedEntities: [Box.AiAgentAllowedEntity]?
        public var ask: Box.AiStudioAgentAsk?
        public var textGen: Box.AiStudioAgentTextGen?
        public var extract: Box.AiStudioAgentExtract?

        @inline(never)
        public init(
            name: String,
            accessState: String,
            iconReference: String? = nil,
            allowedEntities: [Box.AiAgentAllowedEntity]? = nil,
            ask: Box.AiStudioAgentAsk? = nil,
            textGen: Box.AiStudioAgentTextGen? = nil,
            extract: Box.AiStudioAgentExtract? = nil
        ) {
            self.name = name
            self.accessState = accessState
            self.iconReference = iconReference
            self.allowedEntities = allowedEntities
            self.ask = ask
            self.textGen = textGen
            self.extract = extract
            self.type = .aiAgent
        }

        private init(
            type: BoxContracts2.AiAgents.Request.Update.TypeValue,
            name: String,
            accessState: String,
            iconReference: String?,
            allowedEntities: [Box.AiAgentAllowedEntity]?,
            ask: Box.AiStudioAgentAsk?,
            textGen: Box.AiStudioAgentTextGen?,
            extract: Box.AiStudioAgentExtract?
        ) {
            self.type = type
            self.name = name
            self.accessState = accessState
            self.iconReference = iconReference
            self.allowedEntities = allowedEntities
            self.ask = ask
            self.textGen = textGen
            self.extract = extract
        }
    }
}

extension BoxContracts2.AiAgents.Request.Create.TypeValue {
    public var description: String { rawValue }
}

extension BoxContracts2.AiAgents.Request.Create {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case aiAgent = "ai_agent"
    }
}

extension BoxContracts2.AiAgents.Request.Update.TypeValue {
    public var description: String { rawValue }
}

extension BoxContracts2.AiAgents.Request.Update {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case aiAgent = "ai_agent"
    }
}

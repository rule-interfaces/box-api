public import Box_Types
public import Box_Types_1
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension BoxContracts2.Ai {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ExtractStructured: ExtractStructured.Interface, Sendable {
        public protocol Interface {
            func create(_ request: BoxContracts2.Ai.ExtractStructured.Request.Create) async throws(Box.Failure) -> Box.AiExtractStructuredResponse
        }
    }
}

extension BoxContracts2.Ai.ExtractStructured: HTTP.Interface {}

extension BoxContracts2.Ai.ExtractStructured.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2.0/ai/extract_structured"
        HTTP.Body.json(BoxContracts2.Ai.ExtractStructured.Request.Create.self)
    }
}

extension BoxContracts2.Ai.ExtractStructured {
    public enum Request {}
}

extension BoxContracts2.Ai.ExtractStructured.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var items: [Box.AiItemBase]
        public var metadataTemplate: BoxContracts2.Ai.ExtractStructured.Request.Create.MetadataTemplate?
        public var fields: [BoxContracts2.Ai.ExtractStructured.Request.Create.Fields]?
        public var aiAgent: BoxContracts2.Ai.ExtractStructured.Request.Create.AiAgent?
        public var includeConfidenceScore: Bool?
        public var includeReference: Bool?
        public var taxonomySources: [Box.AiTaxonomySource]?

        public init(
            items: [Box.AiItemBase],
            metadataTemplate: BoxContracts2.Ai.ExtractStructured.Request.Create.MetadataTemplate? = nil,
            fields: [BoxContracts2.Ai.ExtractStructured.Request.Create.Fields]? = nil,
            aiAgent: BoxContracts2.Ai.ExtractStructured.Request.Create.AiAgent? = nil,
            includeConfidenceScore: Bool? = nil,
            includeReference: Bool? = nil,
            taxonomySources: [Box.AiTaxonomySource]? = nil
        ) {
            self.items = items
            self.metadataTemplate = metadataTemplate
            self.fields = fields
            self.aiAgent = aiAgent
            self.includeConfidenceScore = includeConfidenceScore
            self.includeReference = includeReference
            self.taxonomySources = taxonomySources
        }
    }
}

extension BoxContracts2.Ai.ExtractStructured.Request.Create.Fields {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Options: Hashable, Sendable, JSON.Coded {
        public var key: String

        public init(key: String) {
            self.key = key
        }
    }
}

extension BoxContracts2.Ai.ExtractStructured.Request.Create.AiAgent {
    public static var coder: Box.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("ai_agent_id") { return .aiAgentReference(try Box.AiAgentReference.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ai_agent_extract_structured") { return .aiAgentExtractStructured(try Box.AiAgentExtractStructured.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .aiAgentReference(let value): try Box.AiAgentReference.coder.json(value)
                case .aiAgentExtractStructured(let value): try Box.AiAgentExtractStructured.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension BoxContracts2.Ai.ExtractStructured.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetadataTemplate: Hashable, Sendable, JSON.Coded {
        public var templateKey: String?
        public var type: String?
        public var scope: String?

        public init(templateKey: String? = nil, type: String? = nil, scope: String? = nil) {
            self.templateKey = templateKey
            self.type = type
            self.scope = scope
        }
    }
}

extension BoxContracts2.Ai.ExtractStructured.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Fields: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var description: String?
        @Named("displayName")
        public var displayName: String?
        public var prompt: String?
        public var type: String?
        public var options: [BoxContracts2.Ai.ExtractStructured.Request.Create.Fields.Options]?
        public var fields: [Box.AiExtractSubField]?
        public var taxonomyKey: String?
        public var namespace: String?
        public var optionsRules: Box.AiOptionsRules?

        public init(
            key: String,
            description: String? = nil,
            displayName: String? = nil,
            prompt: String? = nil,
            type: String? = nil,
            options: [BoxContracts2.Ai.ExtractStructured.Request.Create.Fields.Options]? = nil,
            fields: [Box.AiExtractSubField]? = nil,
            taxonomyKey: String? = nil,
            namespace: String? = nil,
            optionsRules: Box.AiOptionsRules? = nil
        ) {
            self.key = key
            self.description = description
            self.displayName = displayName
            self.prompt = prompt
            self.type = type
            self.options = options
            self.fields = fields
            self.taxonomyKey = taxonomyKey
            self.namespace = namespace
            self.optionsRules = optionsRules
        }
    }
}

extension BoxContracts2.Ai.ExtractStructured.Request.Create {
    public enum AiAgent: Hashable, Sendable, JSON.Coded {
        indirect case aiAgentReference(Box.AiAgentReference)
        indirect case aiAgentExtractStructured(Box.AiAgentExtractStructured)
        case other(JSON)
    }
}

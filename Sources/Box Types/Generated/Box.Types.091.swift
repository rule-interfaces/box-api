public import Box_Types_1
public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiStudioAgentTextGenResponse: Hashable, Sendable, JSON.Coded {
        public let type: Box.AiStudioAgentTextGenResponse.TypeValue
        public var accessState: String
        public var description: String
        public var customInstructions: String?
        public var suggestedQuestions: [String]?
        public var basicGen: Box.AiStudioAgentBasicGenToolResponse?

        public init(accessState: String, description: String, customInstructions: String? = nil, suggestedQuestions: [String]? = nil, basicGen: Box.AiStudioAgentBasicGenToolResponse? = nil) {
            self.accessState = accessState
            self.description = description
            self.customInstructions = customInstructions
            self.suggestedQuestions = suggestedQuestions
            self.basicGen = basicGen
            self.type = .aiAgentTextGen
        }

        private init(
            type: Box.AiStudioAgentTextGenResponse.TypeValue,
            accessState: String,
            description: String,
            customInstructions: String?,
            suggestedQuestions: [String]?,
            basicGen: Box.AiStudioAgentBasicGenToolResponse?
        ) {
            self.type = type
            self.accessState = accessState
            self.description = description
            self.customInstructions = customInstructions
            self.suggestedQuestions = suggestedQuestions
            self.basicGen = basicGen
        }
    }
}

extension Box.AiStudioAgentTextGenResponse.TypeValue {
    public var description: String { rawValue }
}

extension Box.AiStudioAgentTextGenResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case aiAgentTextGen = "ai_agent_text_gen"
    }
}

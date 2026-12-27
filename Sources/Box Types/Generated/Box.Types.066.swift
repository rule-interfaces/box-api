public import Box_Types_1
public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiStudioAgentTextGen: Hashable, Sendable, JSON.Coded {
        public let type: Box.AiStudioAgentTextGen.TypeValue
        public var accessState: String
        public var description: String
        public var customInstructions: String?
        public var suggestedQuestions: [String]?
        public var basicGen: Box.AiStudioAgentBasicGenTool?

        public init(accessState: String, description: String, customInstructions: String? = nil, suggestedQuestions: [String]? = nil, basicGen: Box.AiStudioAgentBasicGenTool? = nil) {
            self.accessState = accessState
            self.description = description
            self.customInstructions = customInstructions
            self.suggestedQuestions = suggestedQuestions
            self.basicGen = basicGen
            self.type = .aiAgentTextGen
        }

        private init(
            type: Box.AiStudioAgentTextGen.TypeValue,
            accessState: String,
            description: String,
            customInstructions: String?,
            suggestedQuestions: [String]?,
            basicGen: Box.AiStudioAgentBasicGenTool?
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

extension Box.AiStudioAgentTextGen.TypeValue {
    public var description: String { rawValue }
}

extension Box.AiStudioAgentTextGen {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case aiAgentTextGen = "ai_agent_text_gen"
    }
}

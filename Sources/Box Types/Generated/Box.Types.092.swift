public import Box_Types_1
public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiStudioAgentExtractResponse: Hashable, Sendable, JSON.Coded {
        public let type: Box.AiStudioAgentExtractResponse.TypeValue
        public var accessState: String
        public var description: String
        public var customInstructions: String?
        public var longText: Box.AiStudioAgentLongTextToolResponse?
        public var basicText: Box.AiStudioAgentBasicTextToolResponse?
        public var basicImage: Box.AiStudioAgentBasicTextToolResponse?

        public init(
            accessState: String,
            description: String,
            customInstructions: String? = nil,
            longText: Box.AiStudioAgentLongTextToolResponse? = nil,
            basicText: Box.AiStudioAgentBasicTextToolResponse? = nil,
            basicImage: Box.AiStudioAgentBasicTextToolResponse? = nil
        ) {
            self.accessState = accessState
            self.description = description
            self.customInstructions = customInstructions
            self.longText = longText
            self.basicText = basicText
            self.basicImage = basicImage
            self.type = .aiAgentExtract
        }

        private init(
            type: Box.AiStudioAgentExtractResponse.TypeValue,
            accessState: String,
            description: String,
            customInstructions: String?,
            longText: Box.AiStudioAgentLongTextToolResponse?,
            basicText: Box.AiStudioAgentBasicTextToolResponse?,
            basicImage: Box.AiStudioAgentBasicTextToolResponse?
        ) {
            self.type = type
            self.accessState = accessState
            self.description = description
            self.customInstructions = customInstructions
            self.longText = longText
            self.basicText = basicText
            self.basicImage = basicImage
        }
    }
}

extension Box.AiStudioAgentExtractResponse.TypeValue {
    public var description: String { rawValue }
}

extension Box.AiStudioAgentExtractResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case aiAgentExtract = "ai_agent_extract"
    }
}

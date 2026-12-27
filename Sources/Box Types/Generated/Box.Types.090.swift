public import Box_Types_1
public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiStudioAgentAskResponse: Hashable, Sendable, JSON.Coded {
        public let type: Box.AiStudioAgentAskResponse.TypeValue
        public var accessState: String
        public var description: String
        public var customInstructions: String?
        public var suggestedQuestions: [String]?
        public var longText: Box.AiStudioAgentLongTextToolResponse?
        public var basicText: Box.AiStudioAgentBasicTextToolResponse?
        public var basicImage: Box.AiStudioAgentBasicTextToolResponse?
        public var spreadsheet: Box.AiStudioAgentSpreadsheetToolResponse?
        public var longTextMulti: Box.AiStudioAgentLongTextToolResponse?
        public var basicTextMulti: Box.AiStudioAgentBasicTextToolResponse?
        public var basicImageMulti: Box.AiStudioAgentBasicTextToolResponse?

        public init(
            accessState: String,
            description: String,
            customInstructions: String? = nil,
            suggestedQuestions: [String]? = nil,
            longText: Box.AiStudioAgentLongTextToolResponse? = nil,
            basicText: Box.AiStudioAgentBasicTextToolResponse? = nil,
            basicImage: Box.AiStudioAgentBasicTextToolResponse? = nil,
            spreadsheet: Box.AiStudioAgentSpreadsheetToolResponse? = nil,
            longTextMulti: Box.AiStudioAgentLongTextToolResponse? = nil,
            basicTextMulti: Box.AiStudioAgentBasicTextToolResponse? = nil,
            basicImageMulti: Box.AiStudioAgentBasicTextToolResponse? = nil
        ) {
            self.accessState = accessState
            self.description = description
            self.customInstructions = customInstructions
            self.suggestedQuestions = suggestedQuestions
            self.longText = longText
            self.basicText = basicText
            self.basicImage = basicImage
            self.spreadsheet = spreadsheet
            self.longTextMulti = longTextMulti
            self.basicTextMulti = basicTextMulti
            self.basicImageMulti = basicImageMulti
            self.type = .aiAgentAsk
        }

        private init(
            type: Box.AiStudioAgentAskResponse.TypeValue,
            accessState: String,
            description: String,
            customInstructions: String?,
            suggestedQuestions: [String]?,
            longText: Box.AiStudioAgentLongTextToolResponse?,
            basicText: Box.AiStudioAgentBasicTextToolResponse?,
            basicImage: Box.AiStudioAgentBasicTextToolResponse?,
            spreadsheet: Box.AiStudioAgentSpreadsheetToolResponse?,
            longTextMulti: Box.AiStudioAgentLongTextToolResponse?,
            basicTextMulti: Box.AiStudioAgentBasicTextToolResponse?,
            basicImageMulti: Box.AiStudioAgentBasicTextToolResponse?
        ) {
            self.type = type
            self.accessState = accessState
            self.description = description
            self.customInstructions = customInstructions
            self.suggestedQuestions = suggestedQuestions
            self.longText = longText
            self.basicText = basicText
            self.basicImage = basicImage
            self.spreadsheet = spreadsheet
            self.longTextMulti = longTextMulti
            self.basicTextMulti = basicTextMulti
            self.basicImageMulti = basicImageMulti
        }
    }
}

extension Box.AiStudioAgentAskResponse.TypeValue {
    public var description: String { rawValue }
}

extension Box.AiStudioAgentAskResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case aiAgentAsk = "ai_agent_ask"
    }
}

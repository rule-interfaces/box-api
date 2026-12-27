public import Box_Types_1
public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiStudioAgentAsk: Hashable, Sendable, JSON.Coded {
        public let type: Box.AiStudioAgentAsk.TypeValue
        public var accessState: String
        public var description: String
        public var customInstructions: String?
        public var suggestedQuestions: [String]?
        public var longText: Box.AiStudioAgentLongTextTool?
        public var basicText: Box.AiStudioAgentBasicTextTool?
        public var basicImage: Box.AiStudioAgentBasicTextTool?
        public var spreadsheet: Box.AiStudioAgentSpreadsheetTool?
        public var longTextMulti: Box.AiStudioAgentLongTextTool?
        public var basicTextMulti: Box.AiStudioAgentBasicTextTool?
        public var basicImageMulti: Box.AiStudioAgentBasicTextTool?

        public init(
            accessState: String,
            description: String,
            customInstructions: String? = nil,
            suggestedQuestions: [String]? = nil,
            longText: Box.AiStudioAgentLongTextTool? = nil,
            basicText: Box.AiStudioAgentBasicTextTool? = nil,
            basicImage: Box.AiStudioAgentBasicTextTool? = nil,
            spreadsheet: Box.AiStudioAgentSpreadsheetTool? = nil,
            longTextMulti: Box.AiStudioAgentLongTextTool? = nil,
            basicTextMulti: Box.AiStudioAgentBasicTextTool? = nil,
            basicImageMulti: Box.AiStudioAgentBasicTextTool? = nil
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
            type: Box.AiStudioAgentAsk.TypeValue,
            accessState: String,
            description: String,
            customInstructions: String?,
            suggestedQuestions: [String]?,
            longText: Box.AiStudioAgentLongTextTool?,
            basicText: Box.AiStudioAgentBasicTextTool?,
            basicImage: Box.AiStudioAgentBasicTextTool?,
            spreadsheet: Box.AiStudioAgentSpreadsheetTool?,
            longTextMulti: Box.AiStudioAgentLongTextTool?,
            basicTextMulti: Box.AiStudioAgentBasicTextTool?,
            basicImageMulti: Box.AiStudioAgentBasicTextTool?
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

extension Box.AiStudioAgentAsk.TypeValue {
    public var description: String { rawValue }
}

extension Box.AiStudioAgentAsk {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case aiAgentAsk = "ai_agent_ask"
    }
}

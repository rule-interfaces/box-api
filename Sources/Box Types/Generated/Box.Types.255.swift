public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiLlmEndpointParamsOpenAi: Hashable, Sendable, JSON.Coded {
        public let type: Box.AiLlmEndpointParamsOpenAi.TypeValue
        public var temperature: Double?
        public var topP: Double?
        public var frequencyPenalty: Double?
        public var presencePenalty: Double?
        public var stop: String?

        public init(temperature: Double? = nil, topP: Double? = nil, frequencyPenalty: Double? = nil, presencePenalty: Double? = nil, stop: String? = nil) {
            self.temperature = temperature
            self.topP = topP
            self.frequencyPenalty = frequencyPenalty
            self.presencePenalty = presencePenalty
            self.stop = stop
            self.type = .openaiParams
        }

        private init(type: Box.AiLlmEndpointParamsOpenAi.TypeValue, temperature: Double?, topP: Double?, frequencyPenalty: Double?, presencePenalty: Double?, stop: String?) {
            self.type = type
            self.temperature = temperature
            self.topP = topP
            self.frequencyPenalty = frequencyPenalty
            self.presencePenalty = presencePenalty
            self.stop = stop
        }
    }
}

extension Box.AiLlmEndpointParamsOpenAi.TypeValue {
    public var description: String { rawValue }
}

extension Box.AiLlmEndpointParamsOpenAi {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case openaiParams = "openai_params"
    }
}

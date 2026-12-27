public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiLlmEndpointParamsGoogle: Hashable, Sendable, JSON.Coded {
        public let type: Box.AiLlmEndpointParamsGoogle.TypeValue
        public var temperature: Double?
        public var topP: Double?
        public var topK: Double?

        public init(temperature: Double? = nil, topP: Double? = nil, topK: Double? = nil) {
            self.temperature = temperature
            self.topP = topP
            self.topK = topK
            self.type = .googleParams
        }

        private init(type: Box.AiLlmEndpointParamsGoogle.TypeValue, temperature: Double?, topP: Double?, topK: Double?) {
            self.type = type
            self.temperature = temperature
            self.topP = topP
            self.topK = topK
        }
    }
}

extension Box.AiLlmEndpointParamsGoogle.TypeValue {
    public var description: String { rawValue }
}

extension Box.AiLlmEndpointParamsGoogle {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case googleParams = "google_params"
    }
}

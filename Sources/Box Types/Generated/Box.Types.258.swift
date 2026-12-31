public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiLlmEndpointParamsIBM: Hashable, Sendable, JSON.Coded {
        public let type: Box.AiLlmEndpointParamsIBM.TypeValue
        public var temperature: Double?
        public var topP: Double?
        public var topK: Double?

        public init(temperature: Double? = nil, topP: Double? = nil, topK: Double? = nil) {
            self.temperature = temperature
            self.topP = topP
            self.topK = topK
            self.type = .ibmParams
        }

        private init(type: Box.AiLlmEndpointParamsIBM.TypeValue, temperature: Double?, topP: Double?, topK: Double?) {
            self.type = type
            self.temperature = temperature
            self.topP = topP
            self.topK = topK
        }
    }
}

extension Box.AiLlmEndpointParamsIBM.TypeValue {
    public var description: String { rawValue }
}

extension Box.AiLlmEndpointParamsIBM {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ibmParams = "ibm_params"
    }
}

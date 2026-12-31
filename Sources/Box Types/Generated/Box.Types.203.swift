public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiAgentInfo: Hashable, Sendable, JSON.Coded {
        public var models: [Box.AiAgentInfo.Models]?
        public var processor: String?

        public init(models: [Box.AiAgentInfo.Models]? = nil, processor: String? = nil) {
            self.models = models
            self.processor = processor
        }
    }
}

extension Box.AiAgentInfo {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Models: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var provider: String?
        public var supportedPurpose: String?

        public init(name: String? = nil, provider: String? = nil, supportedPurpose: String? = nil) {
            self.name = name
            self.provider = provider
            self.supportedPurpose = supportedPurpose
        }
    }
}

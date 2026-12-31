import Coder_Macros
public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiExtractSubField: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var description: String?
        @Named("displayName")
        public var displayName: String?
        public var prompt: String?
        public var type: String?
        public var options: [Box.AiExtractFieldOption]?

        public init(key: String, description: String? = nil, displayName: String? = nil, prompt: String? = nil, type: String? = nil, options: [Box.AiExtractFieldOption]? = nil) {
            self.key = key
            self.description = description
            self.displayName = displayName
            self.prompt = prompt
            self.type = type
            self.options = options
        }
    }
}

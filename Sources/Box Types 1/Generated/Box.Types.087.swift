public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiItemBase: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.AiItemBase.TypeValue
        public var content: String?

        public init(id: String, content: String? = nil) {
            self.id = id
            self.content = content
            self.type = .file
        }

        private init(id: String, type: Box.AiItemBase.TypeValue, content: String?) {
            self.id = id
            self.type = type
            self.content = content
        }
    }
}

extension Box.AiItemBase.TypeValue {
    public var description: String { rawValue }
}

extension Box.AiItemBase {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case file
    }
}

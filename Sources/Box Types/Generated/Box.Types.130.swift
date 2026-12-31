public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiItemAsk: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: Box.AiItemAsk.TypeValue
        public var content: String?

        public init(id: String, type: Box.AiItemAsk.TypeValue, content: String? = nil) {
            self.id = id
            self.type = type
            self.content = content
        }
    }
}

extension Box.AiItemAsk.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "file": .file
            case "hubs": .hubs
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .file: "file"
        case .hubs: "hubs"
        case .other(let value): value
        }
    }
}

extension Box.AiItemAsk {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case file
        case hubs
        case other(String)
    }
}

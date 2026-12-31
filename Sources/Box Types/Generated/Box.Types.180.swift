public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhookMini: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: String?
        public var target: Box.WebhookMini.Target?

        public init(id: String? = nil, type: String? = nil, target: Box.WebhookMini.Target? = nil) {
            self.id = id
            self.type = type
            self.target = target
        }
    }
}

extension Box.WebhookMini.Target.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "file": .file
            case "folder": .folder
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .file: "file"
        case .folder: "folder"
        case .other(let value): value
        }
    }
}

extension Box.WebhookMini.Target {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case file
        case folder
        case other(String)
    }
}

extension Box.WebhookMini {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Target: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: Box.WebhookMini.Target.TypeValue?

        public init(id: String? = nil, type: Box.WebhookMini.Target.TypeValue? = nil) {
            self.id = id
            self.type = type
        }
    }
}

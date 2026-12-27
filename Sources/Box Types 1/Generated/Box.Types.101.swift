public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharedLinkOtpAllowlistEntryWritable: Hashable, Sendable, JSON.Coded {
        public var type: Box.SharedLinkOtpAllowlistEntryWritable.TypeValue
        public var value: String

        public init(type: Box.SharedLinkOtpAllowlistEntryWritable.TypeValue, value: String) {
            self.type = type
            self.value = value
        }
    }
}

extension Box.SharedLinkOtpAllowlistEntryWritable.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "email": .email
            case "domain": .domain
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .email: "email"
        case .domain: "domain"
        case .other(let value): value
        }
    }
}

extension Box.SharedLinkOtpAllowlistEntryWritable {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case email
        case domain
        case other(String)
    }
}

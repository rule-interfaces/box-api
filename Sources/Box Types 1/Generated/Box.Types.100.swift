public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharedLinkOtpAllowlistEntry: Hashable, Sendable, JSON.Coded {
        public var type: Box.SharedLinkOtpAllowlistEntry.TypeValue
        public var value: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var createdBy: Box.SharedLinkOtpAllowlistEntry.CreatedBy

        public init(type: Box.SharedLinkOtpAllowlistEntry.TypeValue, value: String, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, createdBy: Box.SharedLinkOtpAllowlistEntry.CreatedBy) {
            self.type = type
            self.value = value
            self.createdAt = createdAt
            self.createdBy = createdBy
        }
    }
}

extension Box.SharedLinkOtpAllowlistEntry.TypeValue {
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

extension Box.SharedLinkOtpAllowlistEntry.CreatedBy.TypeValue {
    public var description: String { rawValue }
}

extension Box.SharedLinkOtpAllowlistEntry.CreatedBy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Box.SharedLinkOtpAllowlistEntry {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case email
        case domain
        case other(String)
    }
}

extension Box.SharedLinkOtpAllowlistEntry {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatedBy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.SharedLinkOtpAllowlistEntry.CreatedBy.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .user
        }

        private init(id: String, type: Box.SharedLinkOtpAllowlistEntry.CreatedBy.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

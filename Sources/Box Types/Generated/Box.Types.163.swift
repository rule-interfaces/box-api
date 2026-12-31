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
        public var createdBy: Box.UserBase

        public init(type: Box.SharedLinkOtpAllowlistEntry.TypeValue, value: String, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, createdBy: Box.UserBase) {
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

extension Box.SharedLinkOtpAllowlistEntry {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case email
        case domain
        case other(String)
    }
}

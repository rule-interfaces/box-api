public import Box_Types_1
public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShieldInformationBarrier: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: String?
        public var enterprise: Box.EnterpriseBase?
        public var status: Box.ShieldInformationBarrier.Status?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdBy: Box.UserBase?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedBy: Box.UserBase?
        public var enabledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var enabledBy: Box.ShieldInformationBarrier.EnabledBy?

        public init(
            id: String? = nil,
            type: String? = nil,
            enterprise: Box.EnterpriseBase? = nil,
            status: Box.ShieldInformationBarrier.Status? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBy: Box.UserBase? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedBy: Box.UserBase? = nil,
            enabledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            enabledBy: Box.ShieldInformationBarrier.EnabledBy? = nil
        ) {
            self.id = id
            self.type = type
            self.enterprise = enterprise
            self.status = status
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.updatedAt = updatedAt
            self.updatedBy = updatedBy
            self.enabledAt = enabledAt
            self.enabledBy = enabledBy
        }
    }
}

extension Box.ShieldInformationBarrier.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "draft": .draft
            case "pending": .pending
            case "disabled": .disabled
            case "enabled": .enabled
            case "invalid": .invalid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "draft"
        case .pending: "pending"
        case .disabled: "disabled"
        case .enabled: "enabled"
        case .invalid: "invalid"
        case .other(let value): value
        }
    }
}

extension Box.ShieldInformationBarrier.EnabledBy.TypeValue {
    public var description: String { rawValue }
}

extension Box.ShieldInformationBarrier.EnabledBy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Box.ShieldInformationBarrier {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case pending
        case disabled
        case enabled
        case invalid
        case other(String)
    }
}

extension Box.ShieldInformationBarrier {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnabledBy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.ShieldInformationBarrier.EnabledBy.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .user
        }

        private init(id: String, type: Box.ShieldInformationBarrier.EnabledBy.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

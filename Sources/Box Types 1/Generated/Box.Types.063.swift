public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TermsOfService: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.TermsOfService.TypeValue
        public var status: Box.TermsOfService.Status?
        public var enterprise: Box.TermsOfService.Enterprise?
        public var tosType: Box.TermsOfService.TosType?
        public var text: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String,
            status: Box.TermsOfService.Status? = nil,
            enterprise: Box.TermsOfService.Enterprise? = nil,
            tosType: Box.TermsOfService.TosType? = nil,
            text: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.status = status
            self.enterprise = enterprise
            self.tosType = tosType
            self.text = text
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
            self.type = .termsOfService
        }

        private init(
            id: String,
            type: Box.TermsOfService.TypeValue,
            status: Box.TermsOfService.Status?,
            enterprise: Box.TermsOfService.Enterprise?,
            tosType: Box.TermsOfService.TosType?,
            text: String?,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.id = id
            self.type = type
            self.status = status
            self.enterprise = enterprise
            self.tosType = tosType
            self.text = text
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
        }
    }
}

extension Box.TermsOfService.TypeValue {
    public var description: String { rawValue }
}

extension Box.TermsOfService.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension Box.TermsOfService.TosType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "managed": .managed
            case "external": .external
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .managed: "managed"
        case .external: "external"
        case .other(let value): value
        }
    }
}

extension Box.TermsOfService {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case termsOfService = "terms_of_service"
    }
}

extension Box.TermsOfService {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}

extension Box.TermsOfService {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Enterprise: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: String?
        public var name: String?

        public init(id: String? = nil, type: String? = nil, name: String? = nil) {
            self.id = id
            self.type = type
            self.name = name
        }
    }
}

extension Box.TermsOfService {
    public enum TosType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case managed
        case external
        case other(String)
    }
}

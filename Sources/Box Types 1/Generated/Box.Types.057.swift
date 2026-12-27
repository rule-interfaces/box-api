public import Coder
public import Email
import Email_JSON
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LegalHoldPolicyAssignment: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: String?
        public var legalHoldPolicy: Box.LegalHoldPolicyAssignment.LegalHoldPolicy?
        public var assignedTo: Box.LegalHoldPolicyAssignment.AssignedTo?
        public var assignedBy: Box.LegalHoldPolicyAssignment.AssignedBy?
        public var assignedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var filterFields: [Box.LegalHoldPolicyAssignmentFilterField]?

        public init(
            id: String? = nil,
            type: String? = nil,
            legalHoldPolicy: Box.LegalHoldPolicyAssignment.LegalHoldPolicy? = nil,
            assignedTo: Box.LegalHoldPolicyAssignment.AssignedTo? = nil,
            assignedBy: Box.LegalHoldPolicyAssignment.AssignedBy? = nil,
            assignedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            filterFields: [Box.LegalHoldPolicyAssignmentFilterField]? = nil
        ) {
            self.id = id
            self.type = type
            self.legalHoldPolicy = legalHoldPolicy
            self.assignedTo = assignedTo
            self.assignedBy = assignedBy
            self.assignedAt = assignedAt
            self.deletedAt = deletedAt
            self.filterFields = filterFields
        }
    }
}

extension Box.LegalHoldPolicyAssignment.LegalHoldPolicy.TypeValue {
    public var description: String { rawValue }
}

extension Box.LegalHoldPolicyAssignment.LegalHoldPolicy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case legalHoldPolicy = "legal_hold_policy"
    }
}

extension Box.LegalHoldPolicyAssignment.AssignedTo.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "file": .file
            case "file_version": .fileVersion
            case "folder": .folder
            case "user": .user
            case "ownership": .ownership
            case "interactions": .interactions
            case "metadata_template": .metadataTemplate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .file: "file"
        case .fileVersion: "file_version"
        case .folder: "folder"
        case .user: "user"
        case .ownership: "ownership"
        case .interactions: "interactions"
        case .metadataTemplate: "metadata_template"
        case .other(let value): value
        }
    }
}

extension Box.LegalHoldPolicyAssignment.AssignedTo {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case file
        case fileVersion
        case folder
        case user
        case ownership
        case interactions
        case metadataTemplate
        case other(String)
    }
}

extension Box.LegalHoldPolicyAssignment.AssignedBy.TypeValue {
    public var description: String { rawValue }
}

extension Box.LegalHoldPolicyAssignment.AssignedBy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Box.LegalHoldPolicyAssignment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LegalHoldPolicy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.LegalHoldPolicyAssignment.LegalHoldPolicy.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .legalHoldPolicy
        }

        private init(id: String, type: Box.LegalHoldPolicyAssignment.LegalHoldPolicy.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Box.LegalHoldPolicyAssignment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssignedTo: Hashable, Sendable, JSON.Coded {
        public var type: Box.LegalHoldPolicyAssignment.AssignedTo.TypeValue
        public var id: String

        public init(type: Box.LegalHoldPolicyAssignment.AssignedTo.TypeValue, id: String) {
            self.type = type
            self.id = id
        }
    }
}

extension Box.LegalHoldPolicyAssignment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssignedBy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.LegalHoldPolicyAssignment.AssignedBy.TypeValue
        public var name: String?
        public var login: Coder::Coder.Text<Email::Email.Address>?

        public init(id: String, name: String? = nil, login: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.id = id
            self.name = name
            self.login = login
            self.type = .user
        }

        private init(id: String, type: Box.LegalHoldPolicyAssignment.AssignedBy.TypeValue, name: String?, login: Coder::Coder.Text<Email::Email.Address>?) {
            self.id = id
            self.type = type
            self.name = name
            self.login = login
        }
    }
}

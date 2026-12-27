public import Coder
public import Email
import Email_JSON
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetentionPolicyAssignment: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.RetentionPolicyAssignment.TypeValue
        public var retentionPolicy: Box.RetentionPolicyAssignment.RetentionPolicy?
        public var assignedTo: Box.RetentionPolicyAssignment.AssignedTo?
        public var filterFields: [Box.RetentionPolicyAssignment.FilterFields?]?
        public var assignedBy: Box.RetentionPolicyAssignment.AssignedBy?
        public var assignedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var startDateField: String?

        public init(
            id: String,
            retentionPolicy: Box.RetentionPolicyAssignment.RetentionPolicy? = nil,
            assignedTo: Box.RetentionPolicyAssignment.AssignedTo? = nil,
            filterFields: [Box.RetentionPolicyAssignment.FilterFields?]? = nil,
            assignedBy: Box.RetentionPolicyAssignment.AssignedBy? = nil,
            assignedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            startDateField: String? = nil
        ) {
            self.id = id
            self.retentionPolicy = retentionPolicy
            self.assignedTo = assignedTo
            self.filterFields = filterFields
            self.assignedBy = assignedBy
            self.assignedAt = assignedAt
            self.startDateField = startDateField
            self.type = .retentionPolicyAssignment
        }

        private init(
            id: String,
            type: Box.RetentionPolicyAssignment.TypeValue,
            retentionPolicy: Box.RetentionPolicyAssignment.RetentionPolicy?,
            assignedTo: Box.RetentionPolicyAssignment.AssignedTo?,
            filterFields: [Box.RetentionPolicyAssignment.FilterFields?]?,
            assignedBy: Box.RetentionPolicyAssignment.AssignedBy?,
            assignedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            startDateField: String?
        ) {
            self.id = id
            self.type = type
            self.retentionPolicy = retentionPolicy
            self.assignedTo = assignedTo
            self.filterFields = filterFields
            self.assignedBy = assignedBy
            self.assignedAt = assignedAt
            self.startDateField = startDateField
        }
    }
}

extension Box.RetentionPolicyAssignment.TypeValue {
    public var description: String { rawValue }
}

extension Box.RetentionPolicyAssignment.RetentionPolicy.TypeValue {
    public var description: String { rawValue }
}

extension Box.RetentionPolicyAssignment.RetentionPolicy.DispositionAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "permanently_delete": .permanentlyDelete
            case "remove_retention": .removeRetention
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .permanentlyDelete: "permanently_delete"
        case .removeRetention: "remove_retention"
        case .other(let value): value
        }
    }
}

extension Box.RetentionPolicyAssignment.RetentionPolicy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case retentionPolicy = "retention_policy"
    }
}

extension Box.RetentionPolicyAssignment.RetentionPolicy {
    public enum DispositionAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case permanentlyDelete
        case removeRetention
        case other(String)
    }
}

extension Box.RetentionPolicyAssignment.AssignedTo.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "folder": .folder
            case "enterprise": .enterprise
            case "metadata_template": .metadataTemplate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .folder: "folder"
        case .enterprise: "enterprise"
        case .metadataTemplate: "metadata_template"
        case .other(let value): value
        }
    }
}

extension Box.RetentionPolicyAssignment.AssignedTo {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case folder
        case enterprise
        case metadataTemplate
        case other(String)
    }
}

extension Box.RetentionPolicyAssignment.AssignedBy.TypeValue {
    public var description: String { rawValue }
}

extension Box.RetentionPolicyAssignment.AssignedBy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Box.RetentionPolicyAssignment {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case retentionPolicyAssignment = "retention_policy_assignment"
    }
}

extension Box.RetentionPolicyAssignment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetentionPolicy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.RetentionPolicyAssignment.RetentionPolicy.TypeValue
        public var policyName: String?
        public var retentionLength: String?
        public var dispositionAction: Box.RetentionPolicyAssignment.RetentionPolicy.DispositionAction?
        public var maxExtensionLength: Box.RetentionPolicyMaxExtensionLengthResponse?

        public init(
            id: String,
            policyName: String? = nil,
            retentionLength: String? = nil,
            dispositionAction: Box.RetentionPolicyAssignment.RetentionPolicy.DispositionAction? = nil,
            maxExtensionLength: Box.RetentionPolicyMaxExtensionLengthResponse? = nil
        ) {
            self.id = id
            self.policyName = policyName
            self.retentionLength = retentionLength
            self.dispositionAction = dispositionAction
            self.maxExtensionLength = maxExtensionLength
            self.type = .retentionPolicy
        }

        private init(
            id: String,
            type: Box.RetentionPolicyAssignment.RetentionPolicy.TypeValue,
            policyName: String?,
            retentionLength: String?,
            dispositionAction: Box.RetentionPolicyAssignment.RetentionPolicy.DispositionAction?,
            maxExtensionLength: Box.RetentionPolicyMaxExtensionLengthResponse?
        ) {
            self.id = id
            self.type = type
            self.policyName = policyName
            self.retentionLength = retentionLength
            self.dispositionAction = dispositionAction
            self.maxExtensionLength = maxExtensionLength
        }
    }
}

extension Box.RetentionPolicyAssignment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssignedTo: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: Box.RetentionPolicyAssignment.AssignedTo.TypeValue?

        public init(id: String? = nil, type: Box.RetentionPolicyAssignment.AssignedTo.TypeValue? = nil) {
            self.id = id
            self.type = type
        }
    }
}

extension Box.RetentionPolicyAssignment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilterFields: Hashable, Sendable, JSON.Coded {
        public var field: String?
        public var value: String?

        public init(field: String? = nil, value: String? = nil) {
            self.field = field
            self.value = value
        }
    }
}

extension Box.RetentionPolicyAssignment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssignedBy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.RetentionPolicyAssignment.AssignedBy.TypeValue
        public var name: String?
        public var login: Coder::Coder.Text<Email::Email.Address>?

        public init(id: String, name: String? = nil, login: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.id = id
            self.name = name
            self.login = login
            self.type = .user
        }

        private init(id: String, type: Box.RetentionPolicyAssignment.AssignedBy.TypeValue, name: String?, login: Coder::Coder.Text<Email::Email.Address>?) {
            self.id = id
            self.type = type
            self.name = name
            self.login = login
        }
    }
}

public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetentionPolicyAssignment: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.RetentionPolicyAssignment.TypeValue
        public var retentionPolicy: Box.RetentionPolicyMini?
        public var assignedTo: Box.RetentionPolicyAssignment.AssignedTo?
        public var filterFields: [Box.RetentionPolicyAssignment.FilterFields?]?
        public var assignedBy: Box.UserMini?
        public var assignedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var startDateField: String?

        public init(
            id: String,
            retentionPolicy: Box.RetentionPolicyMini? = nil,
            assignedTo: Box.RetentionPolicyAssignment.AssignedTo? = nil,
            filterFields: [Box.RetentionPolicyAssignment.FilterFields?]? = nil,
            assignedBy: Box.UserMini? = nil,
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
            retentionPolicy: Box.RetentionPolicyMini?,
            assignedTo: Box.RetentionPolicyAssignment.AssignedTo?,
            filterFields: [Box.RetentionPolicyAssignment.FilterFields?]?,
            assignedBy: Box.UserMini?,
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

extension Box.RetentionPolicyAssignment {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case retentionPolicyAssignment = "retention_policy_assignment"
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

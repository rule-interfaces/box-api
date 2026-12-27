public import Coder
public import Email
import Email_JSON
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetentionPolicy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.RetentionPolicy.TypeValue
        public var policyName: String?
        public var retentionLength: String?
        public var dispositionAction: Box.RetentionPolicy.DispositionAction?
        public var maxExtensionLength: Box.RetentionPolicyMaxExtensionLengthResponse?
        public var description: String?
        public var policyType: Box.RetentionPolicy.PolicyType?
        public var retentionType: Box.RetentionPolicy.RetentionType?
        public var status: Box.RetentionPolicy.Status?
        public var createdBy: Box.RetentionPolicy.CreatedBy?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var canOwnerExtendRetention: Bool?
        public var areOwnersNotified: Bool?
        public var customNotificationRecipients: [Box.UserMini]?
        public var assignmentCounts: Box.RetentionPolicy.AssignmentCounts?

        public init(
            id: String,
            policyName: String? = nil,
            retentionLength: String? = nil,
            dispositionAction: Box.RetentionPolicy.DispositionAction? = nil,
            maxExtensionLength: Box.RetentionPolicyMaxExtensionLengthResponse? = nil,
            description: String? = nil,
            policyType: Box.RetentionPolicy.PolicyType? = nil,
            retentionType: Box.RetentionPolicy.RetentionType? = nil,
            status: Box.RetentionPolicy.Status? = nil,
            createdBy: Box.RetentionPolicy.CreatedBy? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            canOwnerExtendRetention: Bool? = nil,
            areOwnersNotified: Bool? = nil,
            customNotificationRecipients: [Box.UserMini]? = nil,
            assignmentCounts: Box.RetentionPolicy.AssignmentCounts? = nil
        ) {
            self.id = id
            self.policyName = policyName
            self.retentionLength = retentionLength
            self.dispositionAction = dispositionAction
            self.maxExtensionLength = maxExtensionLength
            self.description = description
            self.policyType = policyType
            self.retentionType = retentionType
            self.status = status
            self.createdBy = createdBy
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
            self.canOwnerExtendRetention = canOwnerExtendRetention
            self.areOwnersNotified = areOwnersNotified
            self.customNotificationRecipients = customNotificationRecipients
            self.assignmentCounts = assignmentCounts
            self.type = .retentionPolicy
        }

        private init(
            id: String,
            type: Box.RetentionPolicy.TypeValue,
            policyName: String?,
            retentionLength: String?,
            dispositionAction: Box.RetentionPolicy.DispositionAction?,
            maxExtensionLength: Box.RetentionPolicyMaxExtensionLengthResponse?,
            description: String?,
            policyType: Box.RetentionPolicy.PolicyType?,
            retentionType: Box.RetentionPolicy.RetentionType?,
            status: Box.RetentionPolicy.Status?,
            createdBy: Box.RetentionPolicy.CreatedBy?,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            canOwnerExtendRetention: Bool?,
            areOwnersNotified: Bool?,
            customNotificationRecipients: [Box.UserMini]?,
            assignmentCounts: Box.RetentionPolicy.AssignmentCounts?
        ) {
            self.id = id
            self.type = type
            self.policyName = policyName
            self.retentionLength = retentionLength
            self.dispositionAction = dispositionAction
            self.maxExtensionLength = maxExtensionLength
            self.description = description
            self.policyType = policyType
            self.retentionType = retentionType
            self.status = status
            self.createdBy = createdBy
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
            self.canOwnerExtendRetention = canOwnerExtendRetention
            self.areOwnersNotified = areOwnersNotified
            self.customNotificationRecipients = customNotificationRecipients
            self.assignmentCounts = assignmentCounts
        }
    }
}

extension Box.RetentionPolicy.TypeValue {
    public var description: String { rawValue }
}

extension Box.RetentionPolicy.DispositionAction {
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

extension Box.RetentionPolicy.PolicyType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "finite": .finite
            case "indefinite": .indefinite
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .finite: "finite"
        case .indefinite: "indefinite"
        case .other(let value): value
        }
    }
}

extension Box.RetentionPolicy.RetentionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "modifiable": .modifiable
            case "non_modifiable": .nonModifiable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .modifiable: "modifiable"
        case .nonModifiable: "non_modifiable"
        case .other(let value): value
        }
    }
}

extension Box.RetentionPolicy.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "retired": .retired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .retired: "retired"
        case .other(let value): value
        }
    }
}

extension Box.RetentionPolicy.CreatedBy.TypeValue {
    public var description: String { rawValue }
}

extension Box.RetentionPolicy.CreatedBy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Box.RetentionPolicy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case retentionPolicy = "retention_policy"
    }
}

extension Box.RetentionPolicy {
    public enum DispositionAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case permanentlyDelete
        case removeRetention
        case other(String)
    }
}

extension Box.RetentionPolicy {
    public enum PolicyType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case finite
        case indefinite
        case other(String)
    }
}

extension Box.RetentionPolicy {
    public enum RetentionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case modifiable
        case nonModifiable
        case other(String)
    }
}

extension Box.RetentionPolicy {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case retired
        case other(String)
    }
}

extension Box.RetentionPolicy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatedBy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.RetentionPolicy.CreatedBy.TypeValue
        public var name: String?
        public var login: Coder::Coder.Text<Email::Email.Address>?

        public init(id: String, name: String? = nil, login: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.id = id
            self.name = name
            self.login = login
            self.type = .user
        }

        private init(id: String, type: Box.RetentionPolicy.CreatedBy.TypeValue, name: String?, login: Coder::Coder.Text<Email::Email.Address>?) {
            self.id = id
            self.type = type
            self.name = name
            self.login = login
        }
    }
}

extension Box.RetentionPolicy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssignmentCounts: Hashable, Sendable, JSON.Coded {
        public var enterprise: Int64?
        public var folder: Int64?
        public var metadataTemplate: Int64?

        public init(enterprise: Int64? = nil, folder: Int64? = nil, metadataTemplate: Int64? = nil) {
            self.enterprise = enterprise
            self.folder = folder
            self.metadataTemplate = metadataTemplate
        }
    }
}

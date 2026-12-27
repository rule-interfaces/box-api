public import Coder
public import Email
import Email_JSON
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LegalHoldPolicy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.LegalHoldPolicy.TypeValue
        public var policyName: String?
        public var description: String?
        public var status: Box.LegalHoldPolicy.Status?
        public var assignmentCounts: Box.LegalHoldPolicy.AssignmentCounts?
        public var createdBy: Box.LegalHoldPolicy.CreatedBy?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var filterStartedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var filterEndedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var releaseNotes: String?

        public init(
            id: String,
            policyName: String? = nil,
            description: String? = nil,
            status: Box.LegalHoldPolicy.Status? = nil,
            assignmentCounts: Box.LegalHoldPolicy.AssignmentCounts? = nil,
            createdBy: Box.LegalHoldPolicy.CreatedBy? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            filterStartedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            filterEndedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            releaseNotes: String? = nil
        ) {
            self.id = id
            self.policyName = policyName
            self.description = description
            self.status = status
            self.assignmentCounts = assignmentCounts
            self.createdBy = createdBy
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
            self.deletedAt = deletedAt
            self.filterStartedAt = filterStartedAt
            self.filterEndedAt = filterEndedAt
            self.releaseNotes = releaseNotes
            self.type = .legalHoldPolicy
        }

        private init(
            id: String,
            type: Box.LegalHoldPolicy.TypeValue,
            policyName: String?,
            description: String?,
            status: Box.LegalHoldPolicy.Status?,
            assignmentCounts: Box.LegalHoldPolicy.AssignmentCounts?,
            createdBy: Box.LegalHoldPolicy.CreatedBy?,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            filterStartedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            filterEndedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            releaseNotes: String?
        ) {
            self.id = id
            self.type = type
            self.policyName = policyName
            self.description = description
            self.status = status
            self.assignmentCounts = assignmentCounts
            self.createdBy = createdBy
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
            self.deletedAt = deletedAt
            self.filterStartedAt = filterStartedAt
            self.filterEndedAt = filterEndedAt
            self.releaseNotes = releaseNotes
        }
    }
}

extension Box.LegalHoldPolicy.TypeValue {
    public var description: String { rawValue }
}

extension Box.LegalHoldPolicy.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "applying": .applying
            case "releasing": .releasing
            case "released": .released
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .applying: "applying"
        case .releasing: "releasing"
        case .released: "released"
        case .other(let value): value
        }
    }
}

extension Box.LegalHoldPolicy.CreatedBy.TypeValue {
    public var description: String { rawValue }
}

extension Box.LegalHoldPolicy.CreatedBy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Box.LegalHoldPolicy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case legalHoldPolicy = "legal_hold_policy"
    }
}

extension Box.LegalHoldPolicy {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case applying
        case releasing
        case released
        case other(String)
    }
}

extension Box.LegalHoldPolicy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssignmentCounts: Hashable, Sendable, JSON.Coded {
        public var user: Int64?
        public var folder: Int64?
        public var file: Int64?
        public var fileVersion: Int64?
        public var ownership: Int64?
        public var interactions: Int64?
        public var metadataTemplate: Int64?

        public init(user: Int64? = nil, folder: Int64? = nil, file: Int64? = nil, fileVersion: Int64? = nil, ownership: Int64? = nil, interactions: Int64? = nil, metadataTemplate: Int64? = nil) {
            self.user = user
            self.folder = folder
            self.file = file
            self.fileVersion = fileVersion
            self.ownership = ownership
            self.interactions = interactions
            self.metadataTemplate = metadataTemplate
        }
    }
}

extension Box.LegalHoldPolicy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatedBy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.LegalHoldPolicy.CreatedBy.TypeValue
        public var name: String?
        public var login: Coder::Coder.Text<Email::Email.Address>?

        public init(id: String, name: String? = nil, login: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.id = id
            self.name = name
            self.login = login
            self.type = .user
        }

        private init(id: String, type: Box.LegalHoldPolicy.CreatedBy.TypeValue, name: String?, login: Coder::Coder.Text<Email::Email.Address>?) {
            self.id = id
            self.type = type
            self.name = name
            self.login = login
        }
    }
}

public import Box_Types_1
public import Coder
public import Email
import Email_JSON
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Collaboration: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.Collaboration.TypeValue
        public var item: Box.Collaboration.Item?
        public var appItem: Box.Collaboration.AppItem?
        public var accessibleBy: Box.CollaborationAccessGrantee?
        public var inviteEmail: String?
        public var role: Box.Collaboration.Role?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var isAccessOnly: Bool?
        public var status: Box.Collaboration.Status?
        public var acknowledgedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdBy: Box.Collaboration.CreatedBy?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var acceptanceRequirementsStatus: Box.Collaboration.AcceptanceRequirementsStatus?

        public init(
            id: String,
            item: Box.Collaboration.Item? = nil,
            appItem: Box.Collaboration.AppItem? = nil,
            accessibleBy: Box.CollaborationAccessGrantee? = nil,
            inviteEmail: String? = nil,
            role: Box.Collaboration.Role? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            isAccessOnly: Bool? = nil,
            status: Box.Collaboration.Status? = nil,
            acknowledgedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBy: Box.Collaboration.CreatedBy? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            acceptanceRequirementsStatus: Box.Collaboration.AcceptanceRequirementsStatus? = nil
        ) {
            self.id = id
            self.item = item
            self.appItem = appItem
            self.accessibleBy = accessibleBy
            self.inviteEmail = inviteEmail
            self.role = role
            self.expiresAt = expiresAt
            self.isAccessOnly = isAccessOnly
            self.status = status
            self.acknowledgedAt = acknowledgedAt
            self.createdBy = createdBy
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
            self.acceptanceRequirementsStatus = acceptanceRequirementsStatus
            self.type = .collaboration
        }

        private init(
            id: String,
            type: Box.Collaboration.TypeValue,
            item: Box.Collaboration.Item?,
            appItem: Box.Collaboration.AppItem?,
            accessibleBy: Box.CollaborationAccessGrantee?,
            inviteEmail: String?,
            role: Box.Collaboration.Role?,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            isAccessOnly: Bool?,
            status: Box.Collaboration.Status?,
            acknowledgedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            createdBy: Box.Collaboration.CreatedBy?,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            acceptanceRequirementsStatus: Box.Collaboration.AcceptanceRequirementsStatus?
        ) {
            self.id = id
            self.type = type
            self.item = item
            self.appItem = appItem
            self.accessibleBy = accessibleBy
            self.inviteEmail = inviteEmail
            self.role = role
            self.expiresAt = expiresAt
            self.isAccessOnly = isAccessOnly
            self.status = status
            self.acknowledgedAt = acknowledgedAt
            self.createdBy = createdBy
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
            self.acceptanceRequirementsStatus = acceptanceRequirementsStatus
        }
    }
}

extension Box.Collaboration.TypeValue {
    public var description: String { rawValue }
}

extension Box.Collaboration.Item {
    public static var coder: Box.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("file") { return .fileMini(try Box.FileMini.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("folder") { return .folderMini(try Box.FolderMini.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("web_link") { return .webLinkMini(try Box.WebLinkMini.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .fileMini(let value): try Box.FileMini.coder.json(value)
                case .folderMini(let value): try Box.FolderMini.coder.json(value)
                case .webLinkMini(let value): try Box.WebLinkMini.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Box.Collaboration.AppItem.TypeValue {
    public var description: String { rawValue }
}

extension Box.Collaboration.AppItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appItem = "app_item"
    }
}

extension Box.Collaboration.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "editor": .editor
            case "viewer": .viewer
            case "previewer": .previewer
            case "uploader": .uploader
            case "previewer uploader": .previewerUploader
            case "viewer uploader": .viewerUploader
            case "co-owner": .coOwner
            case "owner": .owner
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .editor: "editor"
        case .viewer: "viewer"
        case .previewer: "previewer"
        case .uploader: "uploader"
        case .previewerUploader: "previewer uploader"
        case .viewerUploader: "viewer uploader"
        case .coOwner: "co-owner"
        case .owner: "owner"
        case .other(let value): value
        }
    }
}

extension Box.Collaboration.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "accepted": .accepted
            case "pending": .pending
            case "rejected": .rejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accepted: "accepted"
        case .pending: "pending"
        case .rejected: "rejected"
        case .other(let value): value
        }
    }
}

extension Box.Collaboration.CreatedBy.TypeValue {
    public var description: String { rawValue }
}

extension Box.Collaboration.CreatedBy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Box.Collaboration.AcceptanceRequirementsStatus.TermsOfServiceRequirement.TermsOfService.TypeValue {
    public var description: String { rawValue }
}

extension Box.Collaboration.AcceptanceRequirementsStatus.TermsOfServiceRequirement.TermsOfService {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case termsOfService = "terms_of_service"
    }
}

extension Box.Collaboration.AcceptanceRequirementsStatus.TermsOfServiceRequirement {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TermsOfService: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.Collaboration.AcceptanceRequirementsStatus.TermsOfServiceRequirement.TermsOfService.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .termsOfService
        }

        private init(id: String, type: Box.Collaboration.AcceptanceRequirementsStatus.TermsOfServiceRequirement.TermsOfService.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Box.Collaboration.AcceptanceRequirementsStatus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TermsOfServiceRequirement: Hashable, Sendable, JSON.Coded {
        public var isAccepted: Bool?
        public var termsOfService: Box.Collaboration.AcceptanceRequirementsStatus.TermsOfServiceRequirement.TermsOfService?

        public init(isAccepted: Bool? = nil, termsOfService: Box.Collaboration.AcceptanceRequirementsStatus.TermsOfServiceRequirement.TermsOfService? = nil) {
            self.isAccepted = isAccepted
            self.termsOfService = termsOfService
        }
    }
}

extension Box.Collaboration.AcceptanceRequirementsStatus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StrongPasswordRequirement: Hashable, Sendable, JSON.Coded {
        public var enterpriseHasStrongPasswordRequiredForExternalUsers: Bool?
        public var userHasStrongPassword: Bool?

        public init(enterpriseHasStrongPasswordRequiredForExternalUsers: Bool? = nil, userHasStrongPassword: Bool? = nil) {
            self.enterpriseHasStrongPasswordRequiredForExternalUsers = enterpriseHasStrongPasswordRequiredForExternalUsers
            self.userHasStrongPassword = userHasStrongPassword
        }
    }
}

extension Box.Collaboration.AcceptanceRequirementsStatus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TwoFactorAuthenticationRequirement: Hashable, Sendable, JSON.Coded {
        public var enterpriseHasTwoFactorAuthEnabled: Bool?
        public var userHasTwoFactorAuthenticationEnabled: Bool?

        public init(enterpriseHasTwoFactorAuthEnabled: Bool? = nil, userHasTwoFactorAuthenticationEnabled: Bool? = nil) {
            self.enterpriseHasTwoFactorAuthEnabled = enterpriseHasTwoFactorAuthEnabled
            self.userHasTwoFactorAuthenticationEnabled = userHasTwoFactorAuthenticationEnabled
        }
    }
}

extension Box.Collaboration {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case collaboration
    }
}

extension Box.Collaboration {
    public enum Item: Hashable, Sendable, JSON.Coded {
        indirect case fileMini(Box.FileMini)
        indirect case folderMini(Box.FolderMini)
        indirect case webLinkMini(Box.WebLinkMini)
        case other(JSON)
    }
}

extension Box.Collaboration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppItem: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.Collaboration.AppItem.TypeValue
        public var applicationType: String

        public init(id: String, applicationType: String) {
            self.id = id
            self.applicationType = applicationType
            self.type = .appItem
        }

        private init(id: String, type: Box.Collaboration.AppItem.TypeValue, applicationType: String) {
            self.id = id
            self.type = type
            self.applicationType = applicationType
        }
    }
}

extension Box.Collaboration {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case editor
        case viewer
        case previewer
        case uploader
        case previewerUploader
        case viewerUploader
        case coOwner
        case owner
        case other(String)
    }
}

extension Box.Collaboration {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accepted
        case pending
        case rejected
        case other(String)
    }
}

extension Box.Collaboration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatedBy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.Collaboration.CreatedBy.TypeValue
        public var name: String?
        public var login: Coder::Coder.Text<Email::Email.Address>?
        public var isActive: Bool?

        public init(id: String, name: String? = nil, login: Coder::Coder.Text<Email::Email.Address>? = nil, isActive: Bool? = nil) {
            self.id = id
            self.name = name
            self.login = login
            self.isActive = isActive
            self.type = .user
        }

        private init(id: String, type: Box.Collaboration.CreatedBy.TypeValue, name: String?, login: Coder::Coder.Text<Email::Email.Address>?, isActive: Bool?) {
            self.id = id
            self.type = type
            self.name = name
            self.login = login
            self.isActive = isActive
        }
    }
}

extension Box.Collaboration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AcceptanceRequirementsStatus: Hashable, Sendable, JSON.Coded {
        public var termsOfServiceRequirement: Box.Collaboration.AcceptanceRequirementsStatus.TermsOfServiceRequirement?
        public var strongPasswordRequirement: Box.Collaboration.AcceptanceRequirementsStatus.StrongPasswordRequirement?
        public var twoFactorAuthenticationRequirement: Box.Collaboration.AcceptanceRequirementsStatus.TwoFactorAuthenticationRequirement?

        public init(
            termsOfServiceRequirement: Box.Collaboration.AcceptanceRequirementsStatus.TermsOfServiceRequirement? = nil,
            strongPasswordRequirement: Box.Collaboration.AcceptanceRequirementsStatus.StrongPasswordRequirement? = nil,
            twoFactorAuthenticationRequirement: Box.Collaboration.AcceptanceRequirementsStatus.TwoFactorAuthenticationRequirement? = nil
        ) {
            self.termsOfServiceRequirement = termsOfServiceRequirement
            self.strongPasswordRequirement = strongPasswordRequirement
            self.twoFactorAuthenticationRequirement = twoFactorAuthenticationRequirement
        }
    }
}

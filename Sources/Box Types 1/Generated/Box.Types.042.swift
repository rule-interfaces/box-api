public import Coder
public import Email
import Email_JSON
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Webhook: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: String?
        public var target: Box.Webhook.Target?
        public var createdBy: Box.Webhook.CreatedBy?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var address: String?
        public var triggers: [Box.Webhook.Triggers]?

        public init(
            id: String? = nil,
            type: String? = nil,
            target: Box.Webhook.Target? = nil,
            createdBy: Box.Webhook.CreatedBy? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            address: String? = nil,
            triggers: [Box.Webhook.Triggers]? = nil
        ) {
            self.id = id
            self.type = type
            self.target = target
            self.createdBy = createdBy
            self.createdAt = createdAt
            self.address = address
            self.triggers = triggers
        }
    }
}

extension Box.Webhook.Target.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "file": .file
            case "folder": .folder
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .file: "file"
        case .folder: "folder"
        case .other(let value): value
        }
    }
}

extension Box.Webhook.Target {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case file
        case folder
        case other(String)
    }
}

extension Box.Webhook.CreatedBy.TypeValue {
    public var description: String { rawValue }
}

extension Box.Webhook.CreatedBy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Box.Webhook.Triggers {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FILE.UPLOADED": .fileUploaded
            case "FILE.PREVIEWED": .filePreviewed
            case "FILE.DOWNLOADED": .fileDownloaded
            case "FILE.TRASHED": .fileTrashed
            case "FILE.DELETED": .fileDeleted
            case "FILE.RESTORED": .fileRestored
            case "FILE.COPIED": .fileCopied
            case "FILE.MOVED": .fileMoved
            case "FILE.LOCKED": .fileLocked
            case "FILE.UNLOCKED": .fileUnlocked
            case "FILE.RENAMED": .fileRenamed
            case "COMMENT.CREATED": .commentCreated
            case "COMMENT.UPDATED": .commentUpdated
            case "COMMENT.DELETED": .commentDeleted
            case "TASK_ASSIGNMENT.CREATED": .taskAssignmentCreated
            case "TASK_ASSIGNMENT.UPDATED": .taskAssignmentUpdated
            case "METADATA_INSTANCE.CREATED": .metadataInstanceCreated
            case "METADATA_INSTANCE.UPDATED": .metadataInstanceUpdated
            case "METADATA_INSTANCE.DELETED": .metadataInstanceDeleted
            case "FOLDER.CREATED": .folderCreated
            case "FOLDER.RENAMED": .folderRenamed
            case "FOLDER.DOWNLOADED": .folderDownloaded
            case "FOLDER.RESTORED": .folderRestored
            case "FOLDER.DELETED": .folderDeleted
            case "FOLDER.COPIED": .folderCopied
            case "FOLDER.MOVED": .folderMoved
            case "FOLDER.TRASHED": .folderTrashed
            case "WEBHOOK.DELETED": .webhookDeleted
            case "COLLABORATION.CREATED": .collaborationCreated
            case "COLLABORATION.ACCEPTED": .collaborationAccepted
            case "COLLABORATION.REJECTED": .collaborationRejected
            case "COLLABORATION.REMOVED": .collaborationRemoved
            case "COLLABORATION.UPDATED": .collaborationUpdated
            case "SHARED_LINK.DELETED": .sharedLinkDeleted
            case "SHARED_LINK.CREATED": .sharedLinkCreated
            case "SHARED_LINK.UPDATED": .sharedLinkUpdated
            case "SIGN_REQUEST.COMPLETED": .signRequestCompleted
            case "SIGN_REQUEST.DECLINED": .signRequestDeclined
            case "SIGN_REQUEST.EXPIRED": .signRequestExpired
            case "SIGN_REQUEST.SIGNER_EMAIL_BOUNCED": .signRequestSignerEmailBounced
            case "SIGN_REQUEST.SIGN_SIGNER_SIGNED": .signRequestSignSignerSigned
            case "SIGN_REQUEST.SIGN_DOCUMENT_CREATED": .signRequestSignDocumentCreated
            case "SIGN_REQUEST.SIGN_ERROR_FINALIZING": .signRequestSignErrorFinalizing
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fileUploaded: "FILE.UPLOADED"
        case .filePreviewed: "FILE.PREVIEWED"
        case .fileDownloaded: "FILE.DOWNLOADED"
        case .fileTrashed: "FILE.TRASHED"
        case .fileDeleted: "FILE.DELETED"
        case .fileRestored: "FILE.RESTORED"
        case .fileCopied: "FILE.COPIED"
        case .fileMoved: "FILE.MOVED"
        case .fileLocked: "FILE.LOCKED"
        case .fileUnlocked: "FILE.UNLOCKED"
        case .fileRenamed: "FILE.RENAMED"
        case .commentCreated: "COMMENT.CREATED"
        case .commentUpdated: "COMMENT.UPDATED"
        case .commentDeleted: "COMMENT.DELETED"
        case .taskAssignmentCreated: "TASK_ASSIGNMENT.CREATED"
        case .taskAssignmentUpdated: "TASK_ASSIGNMENT.UPDATED"
        case .metadataInstanceCreated: "METADATA_INSTANCE.CREATED"
        case .metadataInstanceUpdated: "METADATA_INSTANCE.UPDATED"
        case .metadataInstanceDeleted: "METADATA_INSTANCE.DELETED"
        case .folderCreated: "FOLDER.CREATED"
        case .folderRenamed: "FOLDER.RENAMED"
        case .folderDownloaded: "FOLDER.DOWNLOADED"
        case .folderRestored: "FOLDER.RESTORED"
        case .folderDeleted: "FOLDER.DELETED"
        case .folderCopied: "FOLDER.COPIED"
        case .folderMoved: "FOLDER.MOVED"
        case .folderTrashed: "FOLDER.TRASHED"
        case .webhookDeleted: "WEBHOOK.DELETED"
        case .collaborationCreated: "COLLABORATION.CREATED"
        case .collaborationAccepted: "COLLABORATION.ACCEPTED"
        case .collaborationRejected: "COLLABORATION.REJECTED"
        case .collaborationRemoved: "COLLABORATION.REMOVED"
        case .collaborationUpdated: "COLLABORATION.UPDATED"
        case .sharedLinkDeleted: "SHARED_LINK.DELETED"
        case .sharedLinkCreated: "SHARED_LINK.CREATED"
        case .sharedLinkUpdated: "SHARED_LINK.UPDATED"
        case .signRequestCompleted: "SIGN_REQUEST.COMPLETED"
        case .signRequestDeclined: "SIGN_REQUEST.DECLINED"
        case .signRequestExpired: "SIGN_REQUEST.EXPIRED"
        case .signRequestSignerEmailBounced: "SIGN_REQUEST.SIGNER_EMAIL_BOUNCED"
        case .signRequestSignSignerSigned: "SIGN_REQUEST.SIGN_SIGNER_SIGNED"
        case .signRequestSignDocumentCreated: "SIGN_REQUEST.SIGN_DOCUMENT_CREATED"
        case .signRequestSignErrorFinalizing: "SIGN_REQUEST.SIGN_ERROR_FINALIZING"
        case .other(let value): value
        }
    }
}

extension Box.Webhook {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Target: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: Box.Webhook.Target.TypeValue?

        public init(id: String? = nil, type: Box.Webhook.Target.TypeValue? = nil) {
            self.id = id
            self.type = type
        }
    }
}

extension Box.Webhook {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatedBy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.Webhook.CreatedBy.TypeValue
        public var name: String?
        public var login: Coder::Coder.Text<Email::Email.Address>?

        public init(id: String, name: String? = nil, login: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.id = id
            self.name = name
            self.login = login
            self.type = .user
        }

        private init(id: String, type: Box.Webhook.CreatedBy.TypeValue, name: String?, login: Coder::Coder.Text<Email::Email.Address>?) {
            self.id = id
            self.type = type
            self.name = name
            self.login = login
        }
    }
}

extension Box.Webhook {
    public enum Triggers: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fileUploaded
        case filePreviewed
        case fileDownloaded
        case fileTrashed
        case fileDeleted
        case fileRestored
        case fileCopied
        case fileMoved
        case fileLocked
        case fileUnlocked
        case fileRenamed
        case commentCreated
        case commentUpdated
        case commentDeleted
        case taskAssignmentCreated
        case taskAssignmentUpdated
        case metadataInstanceCreated
        case metadataInstanceUpdated
        case metadataInstanceDeleted
        case folderCreated
        case folderRenamed
        case folderDownloaded
        case folderRestored
        case folderDeleted
        case folderCopied
        case folderMoved
        case folderTrashed
        case webhookDeleted
        case collaborationCreated
        case collaborationAccepted
        case collaborationRejected
        case collaborationRemoved
        case collaborationUpdated
        case sharedLinkDeleted
        case sharedLinkCreated
        case sharedLinkUpdated
        case signRequestCompleted
        case signRequestDeclined
        case signRequestExpired
        case signRequestSignerEmailBounced
        case signRequestSignSignerSigned
        case signRequestSignDocumentCreated
        case signRequestSignErrorFinalizing
        case other(String)
    }
}

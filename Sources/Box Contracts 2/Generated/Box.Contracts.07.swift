public import Box_Types
public import Box_Types_1
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension BoxContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Webhooks: Webhooks.Interface, Sendable {
        public protocol Interface {
            func get(_ query: BoxContracts2.Webhooks.Request.GetQuery) async throws(Box.Failure) -> Box.Webhooks
            func create(_ request: BoxContracts2.Webhooks.Request.Create) async throws(Box.Failure) -> Box.Webhook
            func get(webhookId: String) async throws(Box.Failure) -> Box.Webhook
            func update(webhookId: String, _ request: BoxContracts2.Webhooks.Request.Update) async throws(Box.Failure) -> Box.Webhook
            func delete(webhookId: String) async throws(Box.Failure)
        }
    }
}

extension BoxContracts2.Webhooks: HTTP.Interface {}

extension BoxContracts2.Webhooks.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/webhooks"
        HTTP.Query.form(BoxContracts2.Webhooks.Request.GetQuery.self)
    }
}

extension BoxContracts2.Webhooks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2.0/webhooks"
        HTTP.Body.json(BoxContracts2.Webhooks.Request.Create.self)
    }
}

extension BoxContracts2.Webhooks.GetWebhookId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/webhooks"
        \.webhookId
    }
}

extension BoxContracts2.Webhooks.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2.0/webhooks"
        \.webhookId
        HTTP.Body.json(BoxContracts2.Webhooks.Request.Update.self)
    }
}

extension BoxContracts2.Webhooks.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2.0/webhooks"
        \.webhookId
    }
}

extension BoxContracts2.Webhooks {
    public enum Request {}
}

extension BoxContracts2.Webhooks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var marker: String?
        public var limit: Int64?

        public init(marker: String? = nil, limit: Int64? = nil) {
            self.marker = marker
            self.limit = limit
        }
    }
}

extension BoxContracts2.Webhooks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var target: BoxContracts2.Webhooks.Request.Create.Target
        public var address: String
        public var triggers: [BoxContracts2.Webhooks.Request.Create.Triggers]

        public init(target: BoxContracts2.Webhooks.Request.Create.Target, address: String, triggers: [BoxContracts2.Webhooks.Request.Create.Triggers]) {
            self.target = target
            self.address = address
            self.triggers = triggers
        }
    }
}

extension BoxContracts2.Webhooks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var target: BoxContracts2.Webhooks.Request.Update.Target?
        public var address: String?
        public var triggers: [BoxContracts2.Webhooks.Request.Update.Triggers]?

        public init(target: BoxContracts2.Webhooks.Request.Update.Target? = nil, address: String? = nil, triggers: [BoxContracts2.Webhooks.Request.Update.Triggers]? = nil) {
            self.target = target
            self.address = address
            self.triggers = triggers
        }
    }
}

extension BoxContracts2.Webhooks.Request.Create.Target.TypeValue {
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

extension BoxContracts2.Webhooks.Request.Create.Target {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case file
        case folder
        case other(String)
    }
}

extension BoxContracts2.Webhooks.Request.Create.Triggers {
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

extension BoxContracts2.Webhooks.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Target: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: BoxContracts2.Webhooks.Request.Create.Target.TypeValue?

        public init(id: String? = nil, type: BoxContracts2.Webhooks.Request.Create.Target.TypeValue? = nil) {
            self.id = id
            self.type = type
        }
    }
}

extension BoxContracts2.Webhooks.Request.Create {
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

extension BoxContracts2.Webhooks.Request.Update.Target.TypeValue {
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

extension BoxContracts2.Webhooks.Request.Update.Target {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case file
        case folder
        case other(String)
    }
}

extension BoxContracts2.Webhooks.Request.Update.Triggers {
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

extension BoxContracts2.Webhooks.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Target: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: BoxContracts2.Webhooks.Request.Update.Target.TypeValue?

        public init(id: String? = nil, type: BoxContracts2.Webhooks.Request.Update.Target.TypeValue? = nil) {
            self.id = id
            self.type = type
        }
    }
}

extension BoxContracts2.Webhooks.Request.Update {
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

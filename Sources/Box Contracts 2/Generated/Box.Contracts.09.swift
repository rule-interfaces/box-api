public import Box_Types
public import Box_Types_1
public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
import JSON
import JSON_IETF_RFC_3339

extension BoxContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            func get(_ query: BoxContracts2.Events.Request.GetQuery) async throws(Box.Failure) -> Box.Events
            func options() async throws(Box.Failure) -> Box.RealtimeServers
        }
    }
}

extension BoxContracts2.Events: HTTP.Interface {}

extension BoxContracts2.Events.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/events"
        HTTP.Query.form(BoxContracts2.Events.Request.GetQuery.self)
    }
}

extension BoxContracts2.Events.Options: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .options
        "2.0/events"
    }
}

extension BoxContracts2.Events {
    public enum Request {}
}

extension BoxContracts2.Events.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var streamType: BoxContracts2.Events.Request.GetQuery.StreamType?
        public var streamPosition: String?
        public var limit: Int64?
        public var eventType: Box.Joined<BoxContracts2.Events.Request.GetQuery.EventType>?
        public var createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            streamType: BoxContracts2.Events.Request.GetQuery.StreamType? = nil,
            streamPosition: String? = nil,
            limit: Int64? = nil,
            eventType: Box.Joined<BoxContracts2.Events.Request.GetQuery.EventType>? = nil,
            createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.streamType = streamType
            self.streamPosition = streamPosition
            self.limit = limit
            self.eventType = eventType
            self.createdAfter = createdAfter
            self.createdBefore = createdBefore
        }
    }
}

extension BoxContracts2.Events.Request.GetQuery.StreamType {
    public var description: String { rawValue }
}

extension BoxContracts2.Events.Request.GetQuery.EventType {
    public var description: String { rawValue }
}

extension BoxContracts2.Events.Request.GetQuery {
    public enum StreamType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case all
        case changes
        case sync
        case adminLogs = "admin_logs"
        case adminLogsStreaming = "admin_logs_streaming"
    }
}

extension BoxContracts2.Events.Request.GetQuery {
    public enum EventType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case accessGranted = "ACCESS_GRANTED"
        case accessRevoked = "ACCESS_REVOKED"
        case addDeviceAssociation = "ADD_DEVICE_ASSOCIATION"
        case addLoginActivityDevice = "ADD_LOGIN_ACTIVITY_DEVICE"
        case adminLogin = "ADMIN_LOGIN"
        case advancedFolderSettingsUpdate = "ADVANCED_FOLDER_SETTINGS_UPDATE"
        case applicationCreated = "APPLICATION_CREATED"
        case applicationPublicKeyAdded = "APPLICATION_PUBLIC_KEY_ADDED"
        case applicationPublicKeyDeleted = "APPLICATION_PUBLIC_KEY_DELETED"
        case changeAdminRole = "CHANGE_ADMIN_ROLE"
        case changeFolderPermission = "CHANGE_FOLDER_PERMISSION"
        case collaborationAccept = "COLLABORATION_ACCEPT"
        case collaborationExpiration = "COLLABORATION_EXPIRATION"
        case collaborationInvite = "COLLABORATION_INVITE"
        case collaborationRemove = "COLLABORATION_REMOVE"
        case collaborationRoleChange = "COLLABORATION_ROLE_CHANGE"
        case commentCreate = "COMMENT_CREATE"
        case commentDelete = "COMMENT_DELETE"
        case commentEdit = "COMMENT_EDIT"
        case contentWorkflowAbnormalDownloadActivity = "CONTENT_WORKFLOW_ABNORMAL_DOWNLOAD_ACTIVITY"
        case contentWorkflowAutomationAdd = "CONTENT_WORKFLOW_AUTOMATION_ADD"
        case contentWorkflowAutomationDelete = "CONTENT_WORKFLOW_AUTOMATION_DELETE"
        case contentWorkflowPolicyAdd = "CONTENT_WORKFLOW_POLICY_ADD"
        case contentWorkflowSharingPolicyViolation = "CONTENT_WORKFLOW_SHARING_POLICY_VIOLATION"
        case contentWorkflowUploadPolicyViolation = "CONTENT_WORKFLOW_UPLOAD_POLICY_VIOLATION"
        case copy = "COPY"
        case dataRetentionCreateRetention = "DATA_RETENTION_CREATE_RETENTION"
        case dataRetentionRemoveRetention = "DATA_RETENTION_REMOVE_RETENTION"
        case delete = "DELETE"
        case deleteUser = "DELETE_USER"
        case deviceTrustCheckFailed = "DEVICE_TRUST_CHECK_FAILED"
        case download = "DOWNLOAD"
        case edit = "EDIT"
        case editUser = "EDIT_USER"
        case emailAliasConfirm = "EMAIL_ALIAS_CONFIRM"
        case emailAliasPrimary = "EMAIL_ALIAS_PRIMARY"
        case emailAliasRemove = "EMAIL_ALIAS_REMOVE"
        case emailUploadDisabled = "EMAIL_UPLOAD_DISABLED"
        case emailUploadEnabled = "EMAIL_UPLOAD_ENABLED"
        case enterpriseAppAuthorizationUpdate = "ENTERPRISE_APP_AUTHORIZATION_UPDATE"
        case externalCollabSecuritySettings = "EXTERNAL_COLLAB_SECURITY_SETTINGS"
        case failedLogin = "FAILED_LOGIN"
        case favorite = "FAVORITE"
        case fileMarkedMalicious = "FILE_MARKED_MALICIOUS"
        case fileRequestCreate = "FILE_REQUEST_CREATE"
        case fileRequestDelete = "FILE_REQUEST_DELETE"
        case fileRequestUpdate = "FILE_REQUEST_UPDATE"
        case fileVersionRestore = "FILE_VERSION_RESTORE"
        case fileWatermarkedDownload = "FILE_WATERMARKED_DOWNLOAD"
        case groupAddItem = "GROUP_ADD_ITEM"
        case groupAddUser = "GROUP_ADD_USER"
        case groupCreation = "GROUP_CREATION"
        case groupDeletion = "GROUP_DELETION"
        case groupEdited = "GROUP_EDITED"
        case groupRemoveItem = "GROUP_REMOVE_ITEM"
        case groupRemoveUser = "GROUP_REMOVE_USER"
        case illegalItemOwnershipTransferByUser = "ILLEGAL_ITEM_OWNERSHIP_TRANSFER_BY_USER"
        case itemEmailSend = "ITEM_EMAIL_SEND"
        case itemModify = "ITEM_MODIFY"
        case itemOpen = "ITEM_OPEN"
        case itemSharedUpdate = "ITEM_SHARED_UPDATE"
        case itemSync = "ITEM_SYNC"
        case itemUnsync = "ITEM_UNSYNC"
        case legalHoldAssignmentCreate = "LEGAL_HOLD_ASSIGNMENT_CREATE"
        case legalHoldAssignmentDelete = "LEGAL_HOLD_ASSIGNMENT_DELETE"
        case legalHoldPolicyCreate = "LEGAL_HOLD_POLICY_CREATE"
        case legalHoldPolicyDelete = "LEGAL_HOLD_POLICY_DELETE"
        case legalHoldPolicyUpdate = "LEGAL_HOLD_POLICY_UPDATE"
        case lock = "LOCK"
        case login = "LOGIN"
        case metadataCascadePolicyApply = "METADATA_CASCADE_POLICY_APPLY"
        case metadataCascadePolicyCreate = "METADATA_CASCADE_POLICY_CREATE"
        case metadataInstanceCopy = "METADATA_INSTANCE_COPY"
        case metadataInstanceCreate = "METADATA_INSTANCE_CREATE"
        case metadataInstanceDelete = "METADATA_INSTANCE_DELETE"
        case metadataInstanceUpdate = "METADATA_INSTANCE_UPDATE"
        case metadataTemplateCreate = "METADATA_TEMPLATE_CREATE"
        case metadataTemplateDelete = "METADATA_TEMPLATE_DELETE"
        case metadataTemplateUpdate = "METADATA_TEMPLATE_UPDATE"
        case move = "MOVE"
        case newUser = "NEW_USER"
        case oauth2AccessTokenRevoke = "OAUTH2_ACCESS_TOKEN_REVOKE"
        case oauth2RefreshTokenRevoke = "OAUTH2_REFRESH_TOKEN_REVOKE"
        case preview = "PREVIEW"
        case removeDeviceAssociation = "REMOVE_DEVICE_ASSOCIATION"
        case removeLoginActivityDevice = "REMOVE_LOGIN_ACTIVITY_DEVICE"
        case rename = "RENAME"
        case retentionPolicyAssignmentAdd = "RETENTION_POLICY_ASSIGNMENT_ADD"
        case share = "SHARE"
        case sharedLinkOneTimePasscodeAccess = "SHARED_LINK_ONE_TIME_PASSCODE_ACCESS"
        case sharedLinkOneTimePasscodeChallenge = "SHARED_LINK_ONE_TIME_PASSCODE_CHALLENGE"
        case sharedLinkSend = "SHARED_LINK_SEND"
        case shareExpiration = "SHARE_EXPIRATION"
        case shieldAlert = "SHIELD_ALERT"
        case shieldDownloadBlocked = "SHIELD_DOWNLOAD_BLOCKED"
        case shieldExternalCollabAccessBlocked = "SHIELD_EXTERNAL_COLLAB_ACCESS_BLOCKED"
        case shieldExternalCollabAccessBlockedMissingJustification = "SHIELD_EXTERNAL_COLLAB_ACCESS_BLOCKED_MISSING_JUSTIFICATION"
        case shieldExternalCollabAccessJustified = "SHIELD_EXTERNAL_COLLAB_ACCESS_JUSTIFIED"
        case shieldExternalCollabInviteBlocked = "SHIELD_EXTERNAL_COLLAB_INVITE_BLOCKED"
        case shieldExternalCollabInviteBlockedMissingJustification = "SHIELD_EXTERNAL_COLLAB_INVITE_BLOCKED_MISSING_JUSTIFICATION"
        case shieldExternalCollabInviteJustified = "SHIELD_EXTERNAL_COLLAB_INVITE_JUSTIFIED"
        case shieldJustificationApproval = "SHIELD_JUSTIFICATION_APPROVAL"
        case shieldPreviewBlocked = "SHIELD_PREVIEW_BLOCKED"
        case shieldSharedLinkAccessBlocked = "SHIELD_SHARED_LINK_ACCESS_BLOCKED"
        case shieldSharedLinkStatusRestrictedOnCreate = "SHIELD_SHARED_LINK_STATUS_RESTRICTED_ON_CREATE"
        case shieldSharedLinkStatusRestrictedOnUpdate = "SHIELD_SHARED_LINK_STATUS_RESTRICTED_ON_UPDATE"
        case signDocumentAssigned = "SIGN_DOCUMENT_ASSIGNED"
        case signDocumentCancelled = "SIGN_DOCUMENT_CANCELLED"
        case signDocumentCompleted = "SIGN_DOCUMENT_COMPLETED"
        case signDocumentConverted = "SIGN_DOCUMENT_CONVERTED"
        case signDocumentCreated = "SIGN_DOCUMENT_CREATED"
        case signDocumentDeclined = "SIGN_DOCUMENT_DECLINED"
        case signDocumentExpired = "SIGN_DOCUMENT_EXPIRED"
        case signDocumentSigned = "SIGN_DOCUMENT_SIGNED"
        case signDocumentViewedBySigned = "SIGN_DOCUMENT_VIEWED_BY_SIGNED"
        case signerDownloaded = "SIGNER_DOWNLOADED"
        case signerForwarded = "SIGNER_FORWARDED"
        case storageExpiration = "STORAGE_EXPIRATION"
        case taskAssignmentCreate = "TASK_ASSIGNMENT_CREATE"
        case taskAssignmentDelete = "TASK_ASSIGNMENT_DELETE"
        case taskAssignmentUpdate = "TASK_ASSIGNMENT_UPDATE"
        case taskCreate = "TASK_CREATE"
        case taskUpdate = "TASK_UPDATE"
        case termsOfServiceAccept = "TERMS_OF_SERVICE_ACCEPT"
        case termsOfServiceReject = "TERMS_OF_SERVICE_REJECT"
        case undelete = "UNDELETE"
        case unfavorite = "UNFAVORITE"
        case unlock = "UNLOCK"
        case unshare = "UNSHARE"
        case updateCollaborationExpiration = "UPDATE_COLLABORATION_EXPIRATION"
        case updateShareExpiration = "UPDATE_SHARE_EXPIRATION"
        case upload = "UPLOAD"
        case userAuthenticateOauth2AccessTokenCreate = "USER_AUTHENTICATE_OAUTH2_ACCESS_TOKEN_CREATE"
        case watermarkLabelCreate = "WATERMARK_LABEL_CREATE"
        case watermarkLabelDelete = "WATERMARK_LABEL_DELETE"
        case workflowAutomationCreate = "WORKFLOW_AUTOMATION_CREATE"
        case workflowAutomationDelete = "WORKFLOW_AUTOMATION_DELETE"
        case workflowAutomationUpdate = "WORKFLOW_AUTOMATION_UPDATE"
    }
}

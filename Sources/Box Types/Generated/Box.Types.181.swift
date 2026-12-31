public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Event: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var recordedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var eventId: String?
        public var createdBy: Box.UserMini?
        public var eventType: Box.Event.EventType?
        public var sessionId: String?
        public var source: Box.EventSourceResource?
        public var additionalDetails: JSON?

        public init(
            type: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            recordedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            eventId: String? = nil,
            createdBy: Box.UserMini? = nil,
            eventType: Box.Event.EventType? = nil,
            sessionId: String? = nil,
            source: Box.EventSourceResource? = nil,
            additionalDetails: JSON? = nil
        ) {
            self.type = type
            self.createdAt = createdAt
            self.recordedAt = recordedAt
            self.eventId = eventId
            self.createdBy = createdBy
            self.eventType = eventType
            self.sessionId = sessionId
            self.source = source
            self.additionalDetails = additionalDetails
        }
    }
}

extension Box.Event.EventType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACCESS_GRANTED": .accessGranted
            case "ACCESS_REVOKED": .accessRevoked
            case "ADD_DEVICE_ASSOCIATION": .addDeviceAssociation
            case "ADD_LOGIN_ACTIVITY_DEVICE": .addLoginActivityDevice
            case "ADMIN_LOGIN": .adminLogin
            case "ADVANCED_FOLDER_SETTINGS_UPDATE": .advancedFolderSettingsUpdate
            case "AI_SECURITY_DETECTION": .aiSecurityDetection
            case "ANNOTATIONV2_CREATE": .annotationv2Create
            case "ANNOTATIONV2_DELETE": .annotationv2Delete
            case "ANNOTATIONV2_EDIT": .annotationv2Edit
            case "APPLICATION_CREATED": .applicationCreated
            case "APPLICATION_PUBLIC_KEY_ADDED": .applicationPublicKeyAdded
            case "APPLICATION_PUBLIC_KEY_DELETED": .applicationPublicKeyDeleted
            case "BOX_AI_USER_FAILED_REQUEST": .boxAiUserFailedRequest
            case "BOX_AI_USER_REQUEST": .boxAiUserRequest
            case "CHANGE_ADMIN_ROLE": .changeAdminRole
            case "CHANGE_FOLDER_PERMISSION": .changeFolderPermission
            case "COLLABORATION_ACCEPT": .collaborationAccept
            case "COLLABORATION_EXPIRATION": .collaborationExpiration
            case "COLLABORATION_INVITE": .collaborationInvite
            case "COLLABORATION_REMOVE": .collaborationRemove
            case "COLLABORATION_ROLE_CHANGE": .collaborationRoleChange
            case "COLLAB_ADD_COLLABORATOR": .collabAddCollaborator
            case "COLLAB_INVITE_COLLABORATOR": .collabInviteCollaborator
            case "COLLAB_REMOVE_COLLABORATOR": .collabRemoveCollaborator
            case "COLLAB_ROLE_CHANGE": .collabRoleChange
            case "COLLECTION_CREATE": .collectionCreate
            case "COLLECTION_DELETE": .collectionDelete
            case "COLLECTION_ITEM_CREATE": .collectionItemCreate
            case "COLLECTION_ITEM_DELETE": .collectionItemDelete
            case "COLLECTION_ITEM_UPDATE": .collectionItemUpdate
            case "COLLECTION_UPDATE": .collectionUpdate
            case "COMMENT_CREATE": .commentCreate
            case "COMMENT_DELETE": .commentDelete
            case "COMMENT_EDIT": .commentEdit
            case "CONTENT_ACCESS": .contentAccess
            case "CONTENT_RECOVERY_REPORT_CREATE": .contentRecoveryReportCreate
            case "CONTENT_RECOVERY_REPORT_DELETE": .contentRecoveryReportDelete
            case "CONTENT_RECOVERY_REPORT_INITIATE": .contentRecoveryReportInitiate
            case "CONTENT_WORKFLOW_ABNORMAL_DOWNLOAD_ACTIVITY": .contentWorkflowAbnormalDownloadActivity
            case "CONTENT_WORKFLOW_AUTOMATION_ADD": .contentWorkflowAutomationAdd
            case "CONTENT_WORKFLOW_AUTOMATION_DELETE": .contentWorkflowAutomationDelete
            case "CONTENT_WORKFLOW_POLICY_ADD": .contentWorkflowPolicyAdd
            case "CONTENT_WORKFLOW_SHARING_POLICY_VIOLATION": .contentWorkflowSharingPolicyViolation
            case "CONTENT_WORKFLOW_UPLOAD_POLICY_VIOLATION": .contentWorkflowUploadPolicyViolation
            case "COPY": .copy
            case "DATA_RETENTION_CREATE_RETENTION": .dataRetentionCreateRetention
            case "DATA_RETENTION_REMOVE_RETENTION": .dataRetentionRemoveRetention
            case "DELETE": .delete
            case "DELETE_USER": .deleteUser
            case "DEVICE_TRUST_CHECK_FAILED": .deviceTrustCheckFailed
            case "DISABLE_MULTI_FACTOR_AUTH": .disableMultiFactorAuth
            case "DOWNLOAD": .download
            case "EDIT": .edit
            case "EDIT_USER": .editUser
            case "EDR_CROWDSTRIKE_ACCESS_ALLOWED_NO_CROWDSTRIKE_DEVICE": .edrCrowdstrikeAccessAllowedNoCrowdstrikeDevice
            case "EDR_CROWDSTRIKE_ACCESS_REVOKED": .edrCrowdstrikeAccessRevoked
            case "EDR_CROWDSTRIKE_BOX_TOOLS_OUTDATED": .edrCrowdstrikeBoxToolsOutdated
            case "EDR_CROWDSTRIKE_DEVICE_DETECTED": .edrCrowdstrikeDeviceDetected
            case "EDR_CROWDSTRIKE_DRIVE_OUTDATED": .edrCrowdstrikeDriveOutdated
            case "EDR_CROWDSTRIKE_NO_BOX_TOOLS": .edrCrowdstrikeNoBoxTools
            case "EMAIL_ALIAS_CONFIRM": .emailAliasConfirm
            case "EMAIL_ALIAS_PRIMARY": .emailAliasPrimary
            case "EMAIL_ALIAS_REMOVE": .emailAliasRemove
            case "EMAIL_UPLOAD_DISABLED": .emailUploadDisabled
            case "EMAIL_UPLOAD_ENABLED": .emailUploadEnabled
            case "ENABLE_MULTI_FACTOR_AUTH": .enableMultiFactorAuth
            case "ENABLE_TWO_FACTOR_AUTH": .enableTwoFactorAuth
            case "ENTERPRISE_APP_AUTHORIZATION_UPDATE": .enterpriseAppAuthorizationUpdate
            case "EXTERNAL_COLLAB_SECURITY_SETTINGS": .externalCollabSecuritySettings
            case "FAILED_LOGIN": .failedLogin
            case "FAVORITE": .favorite
            case "FILE_MARKED_MALICIOUS": .fileMarkedMalicious
            case "FILE_REQUEST_CREATE": .fileRequestCreate
            case "FILE_REQUEST_DELETE": .fileRequestDelete
            case "FILE_REQUEST_UPDATE": .fileRequestUpdate
            case "FILE_VERSION_RESTORE": .fileVersionRestore
            case "FILE_WATERMARKED_DOWNLOAD": .fileWatermarkedDownload
            case "GROUP_ADD_ITEM": .groupAddItem
            case "GROUP_ADD_USER": .groupAddUser
            case "GROUP_ADMIN_CREATED": .groupAdminCreated
            case "GROUP_ADMIN_DELETED": .groupAdminDeleted
            case "GROUP_ADMIN_PERMISSIONS_UPDATED": .groupAdminPermissionsUpdated
            case "GROUP_CREATION": .groupCreation
            case "GROUP_DELETION": .groupDeletion
            case "GROUP_EDITED": .groupEdited
            case "GROUP_REMOVE_ITEM": .groupRemoveItem
            case "GROUP_REMOVE_USER": .groupRemoveUser
            case "ILLEGAL_ITEM_OWNERSHIP_TRANSFER_BY_USER": .illegalItemOwnershipTransferByUser
            case "ITEM_ASSOCIATION_CREATED": .itemAssociationCreated
            case "ITEM_ASSOCIATION_DELETED": .itemAssociationDeleted
            case "ITEM_ASSOCIATION_UPDATED": .itemAssociationUpdated
            case "ITEM_COPY": .itemCopy
            case "ITEM_CREATE": .itemCreate
            case "ITEM_DOWNLOAD": .itemDownload
            case "ITEM_EMAIL_SEND": .itemEmailSend
            case "ITEM_MAKE_CURRENT_VERSION": .itemMakeCurrentVersion
            case "ITEM_MODIFY": .itemModify
            case "ITEM_MOVE": .itemMove
            case "ITEM_OPEN": .itemOpen
            case "ITEM_PREVIEW": .itemPreview
            case "ITEM_RENAME": .itemRename
            case "ITEM_SHARED": .itemShared
            case "ITEM_SHARED_CREATE": .itemSharedCreate
            case "ITEM_SHARED_UNSHARE": .itemSharedUnshare
            case "ITEM_SHARED_UPDATE": .itemSharedUpdate
            case "ITEM_SYNC": .itemSync
            case "ITEM_TRASH": .itemTrash
            case "ITEM_UNDELETE_VIA_TRASH": .itemUndeleteViaTrash
            case "ITEM_UNSYNC": .itemUnsync
            case "ITEM_UPLOAD": .itemUpload
            case "LEGAL_HOLD_ASSIGNMENT_CREATE": .legalHoldAssignmentCreate
            case "LEGAL_HOLD_ASSIGNMENT_DELETE": .legalHoldAssignmentDelete
            case "LEGAL_HOLD_POLICY_CREATE": .legalHoldPolicyCreate
            case "LEGAL_HOLD_POLICY_DELETE": .legalHoldPolicyDelete
            case "LEGAL_HOLD_POLICY_UPDATE": .legalHoldPolicyUpdate
            case "LOCK": .lock
            case "LOCK_CREATE": .lockCreate
            case "LOCK_DESTROY": .lockDestroy
            case "LOGIN": .login
            case "MASTER_INVITE_ACCEPT": .masterInviteAccept
            case "MASTER_INVITE_REJECT": .masterInviteReject
            case "METADATA_CASCADE_POLICY_APPLY": .metadataCascadePolicyApply
            case "METADATA_CASCADE_POLICY_CREATE": .metadataCascadePolicyCreate
            case "METADATA_INSTANCE_COPY": .metadataInstanceCopy
            case "METADATA_INSTANCE_CREATE": .metadataInstanceCreate
            case "METADATA_INSTANCE_DELETE": .metadataInstanceDelete
            case "METADATA_INSTANCE_UPDATE": .metadataInstanceUpdate
            case "METADATA_TEMPLATE_CREATE": .metadataTemplateCreate
            case "METADATA_TEMPLATE_DELETE": .metadataTemplateDelete
            case "METADATA_TEMPLATE_UPDATE": .metadataTemplateUpdate
            case "MOVE": .move
            case "NEW_USER": .newUser
            case "OAUTH2_ACCESS_TOKEN_REVOKE": .oauth2AccessTokenRevoke
            case "OAUTH2_REFRESH_TOKEN_REVOKE": .oauth2RefreshTokenRevoke
            case "PREVIEW": .preview
            case "REMOVE_DEVICE_ASSOCIATION": .removeDeviceAssociation
            case "REMOVE_LOGIN_ACTIVITY_DEVICE": .removeLoginActivityDevice
            case "RENAME": .rename
            case "RETENTION_POLICY_ASSIGNMENT_ADD": .retentionPolicyAssignmentAdd
            case "SHARE": .share
            case "SHARED_LINK_ONE_TIME_PASSCODE_ACCESS": .sharedLinkOneTimePasscodeAccess
            case "SHARED_LINK_ONE_TIME_PASSCODE_CHALLENGE": .sharedLinkOneTimePasscodeChallenge
            case "SHARED_LINK_REDIRECT_OUT_OF_SHARED_CONTEXT": .sharedLinkRedirectOutOfSharedContext
            case "SHARED_LINK_SEND": .sharedLinkSend
            case "SHARE_EXPIRATION": .shareExpiration
            case "SHIELD_ACCESS_POLICY_CREATED": .shieldAccessPolicyCreated
            case "SHIELD_ACCESS_POLICY_DELETED": .shieldAccessPolicyDeleted
            case "SHIELD_ACCESS_POLICY_UPDATED": .shieldAccessPolicyUpdated
            case "SHIELD_ALERT": .shieldAlert
            case "SHIELD_DOWNLOAD_BLOCKED": .shieldDownloadBlocked
            case "SHIELD_EXTERNAL_COLLAB_ACCESS_BLOCKED": .shieldExternalCollabAccessBlocked
            case "SHIELD_EXTERNAL_COLLAB_ACCESS_BLOCKED_MISSING_JUSTIFICATION": .shieldExternalCollabAccessBlockedMissingJustification
            case "SHIELD_EXTERNAL_COLLAB_ACCESS_JUSTIFIED": .shieldExternalCollabAccessJustified
            case "SHIELD_EXTERNAL_COLLAB_INVITE_BLOCKED": .shieldExternalCollabInviteBlocked
            case "SHIELD_EXTERNAL_COLLAB_INVITE_BLOCKED_MISSING_JUSTIFICATION": .shieldExternalCollabInviteBlockedMissingJustification
            case "SHIELD_EXTERNAL_COLLAB_INVITE_JUSTIFIED": .shieldExternalCollabInviteJustified
            case "SHIELD_INFORMATION_BARRIER_COLLAB_BLOCKED": .shieldInformationBarrierCollabBlocked
            case "SHIELD_INFORMATION_BARRIER_DISABLED": .shieldInformationBarrierDisabled
            case "SHIELD_INFORMATION_BARRIER_ENABLED": .shieldInformationBarrierEnabled
            case "SHIELD_INFORMATION_BARRIER_GROUP_ADD_USER_BLOCKED": .shieldInformationBarrierGroupAddUserBlocked
            case "SHIELD_INFORMATION_BARRIER_ITEM_COPY_BLOCKED": .shieldInformationBarrierItemCopyBlocked
            case "SHIELD_INFORMATION_BARRIER_ITEM_MOVE_BLOCKED": .shieldInformationBarrierItemMoveBlocked
            case "SHIELD_INFORMATION_BARRIER_ITEM_OWNER_TRANSFER_BLOCKED": .shieldInformationBarrierItemOwnerTransferBlocked
            case "SHIELD_INFORMATION_BARRIER_PENDING": .shieldInformationBarrierPending
            case "SHIELD_INFORMATION_BARRIER_SHARED_ITEM_ACCESS_BLOCKED": .shieldInformationBarrierSharedItemAccessBlocked
            case "SHIELD_JUSTIFICATION_APPROVAL": .shieldJustificationApproval
            case "SHIELD_PREVIEW_BLOCKED": .shieldPreviewBlocked
            case "SHIELD_SHARED_LINK_ACCESS_BLOCKED": .shieldSharedLinkAccessBlocked
            case "SHIELD_SHARED_LINK_STATUS_RESTRICTED_ON_CREATE": .shieldSharedLinkStatusRestrictedOnCreate
            case "SHIELD_SHARED_LINK_STATUS_RESTRICTED_ON_UPDATE": .shieldSharedLinkStatusRestrictedOnUpdate
            case "SIGN_DOCUMENT_ASSIGNED": .signDocumentAssigned
            case "SIGN_DOCUMENT_CANCELLED": .signDocumentCancelled
            case "SIGN_DOCUMENT_COMPLETED": .signDocumentCompleted
            case "SIGN_DOCUMENT_CONVERTED": .signDocumentConverted
            case "SIGN_DOCUMENT_CREATED": .signDocumentCreated
            case "SIGN_DOCUMENT_DECLINED": .signDocumentDeclined
            case "SIGN_DOCUMENT_EXPIRED": .signDocumentExpired
            case "SIGN_DOCUMENT_SIGNED": .signDocumentSigned
            case "SIGN_DOCUMENT_VIEWED_BY_SIGNED": .signDocumentViewedBySigned
            case "SIGN_DOCUMENT_VIEWED_BY_SIGNER": .signDocumentViewedBySigner
            case "SIGNER_DOWNLOADED": .signerDownloaded
            case "SIGNER_FORWARDED": .signerForwarded
            case "STORAGE_EXPIRATION": .storageExpiration
            case "TAG_ITEM_CREATE": .tagItemCreate
            case "TASK_ASSIGNMENT_CREATE": .taskAssignmentCreate
            case "TASK_ASSIGNMENT_DELETE": .taskAssignmentDelete
            case "TASK_ASSIGNMENT_UPDATE": .taskAssignmentUpdate
            case "TASK_CREATE": .taskCreate
            case "TASK_UPDATE": .taskUpdate
            case "TERMS_OF_SERVICE_ACCEPT": .termsOfServiceAccept
            case "TERMS_OF_SERVICE_REJECT": .termsOfServiceReject
            case "UNDELETE": .undelete
            case "UNFAVORITE": .unfavorite
            case "UNLOCK": .unlock
            case "UNSHARE": .unshare
            case "UPDATE_COLLABORATION_EXPIRATION": .updateCollaborationExpiration
            case "UPDATE_SHARE_EXPIRATION": .updateShareExpiration
            case "UPLOAD": .upload
            case "USER_AUTHENTICATE_OAUTH2_ACCESS_TOKEN_CREATE": .userAuthenticateOauth2AccessTokenCreate
            case "WATERMARK_LABEL_CREATE": .watermarkLabelCreate
            case "WATERMARK_LABEL_DELETE": .watermarkLabelDelete
            case "WORKFLOW_AUTOMATION_CREATE": .workflowAutomationCreate
            case "WORKFLOW_AUTOMATION_DELETE": .workflowAutomationDelete
            case "WORKFLOW_AUTOMATION_UPDATE": .workflowAutomationUpdate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accessGranted: "ACCESS_GRANTED"
        case .accessRevoked: "ACCESS_REVOKED"
        case .addDeviceAssociation: "ADD_DEVICE_ASSOCIATION"
        case .addLoginActivityDevice: "ADD_LOGIN_ACTIVITY_DEVICE"
        case .adminLogin: "ADMIN_LOGIN"
        case .advancedFolderSettingsUpdate: "ADVANCED_FOLDER_SETTINGS_UPDATE"
        case .aiSecurityDetection: "AI_SECURITY_DETECTION"
        case .annotationv2Create: "ANNOTATIONV2_CREATE"
        case .annotationv2Delete: "ANNOTATIONV2_DELETE"
        case .annotationv2Edit: "ANNOTATIONV2_EDIT"
        case .applicationCreated: "APPLICATION_CREATED"
        case .applicationPublicKeyAdded: "APPLICATION_PUBLIC_KEY_ADDED"
        case .applicationPublicKeyDeleted: "APPLICATION_PUBLIC_KEY_DELETED"
        case .boxAiUserFailedRequest: "BOX_AI_USER_FAILED_REQUEST"
        case .boxAiUserRequest: "BOX_AI_USER_REQUEST"
        case .changeAdminRole: "CHANGE_ADMIN_ROLE"
        case .changeFolderPermission: "CHANGE_FOLDER_PERMISSION"
        case .collaborationAccept: "COLLABORATION_ACCEPT"
        case .collaborationExpiration: "COLLABORATION_EXPIRATION"
        case .collaborationInvite: "COLLABORATION_INVITE"
        case .collaborationRemove: "COLLABORATION_REMOVE"
        case .collaborationRoleChange: "COLLABORATION_ROLE_CHANGE"
        case .collabAddCollaborator: "COLLAB_ADD_COLLABORATOR"
        case .collabInviteCollaborator: "COLLAB_INVITE_COLLABORATOR"
        case .collabRemoveCollaborator: "COLLAB_REMOVE_COLLABORATOR"
        case .collabRoleChange: "COLLAB_ROLE_CHANGE"
        case .collectionCreate: "COLLECTION_CREATE"
        case .collectionDelete: "COLLECTION_DELETE"
        case .collectionItemCreate: "COLLECTION_ITEM_CREATE"
        case .collectionItemDelete: "COLLECTION_ITEM_DELETE"
        case .collectionItemUpdate: "COLLECTION_ITEM_UPDATE"
        case .collectionUpdate: "COLLECTION_UPDATE"
        case .commentCreate: "COMMENT_CREATE"
        case .commentDelete: "COMMENT_DELETE"
        case .commentEdit: "COMMENT_EDIT"
        case .contentAccess: "CONTENT_ACCESS"
        case .contentRecoveryReportCreate: "CONTENT_RECOVERY_REPORT_CREATE"
        case .contentRecoveryReportDelete: "CONTENT_RECOVERY_REPORT_DELETE"
        case .contentRecoveryReportInitiate: "CONTENT_RECOVERY_REPORT_INITIATE"
        case .contentWorkflowAbnormalDownloadActivity: "CONTENT_WORKFLOW_ABNORMAL_DOWNLOAD_ACTIVITY"
        case .contentWorkflowAutomationAdd: "CONTENT_WORKFLOW_AUTOMATION_ADD"
        case .contentWorkflowAutomationDelete: "CONTENT_WORKFLOW_AUTOMATION_DELETE"
        case .contentWorkflowPolicyAdd: "CONTENT_WORKFLOW_POLICY_ADD"
        case .contentWorkflowSharingPolicyViolation: "CONTENT_WORKFLOW_SHARING_POLICY_VIOLATION"
        case .contentWorkflowUploadPolicyViolation: "CONTENT_WORKFLOW_UPLOAD_POLICY_VIOLATION"
        case .copy: "COPY"
        case .dataRetentionCreateRetention: "DATA_RETENTION_CREATE_RETENTION"
        case .dataRetentionRemoveRetention: "DATA_RETENTION_REMOVE_RETENTION"
        case .delete: "DELETE"
        case .deleteUser: "DELETE_USER"
        case .deviceTrustCheckFailed: "DEVICE_TRUST_CHECK_FAILED"
        case .disableMultiFactorAuth: "DISABLE_MULTI_FACTOR_AUTH"
        case .download: "DOWNLOAD"
        case .edit: "EDIT"
        case .editUser: "EDIT_USER"
        case .edrCrowdstrikeAccessAllowedNoCrowdstrikeDevice: "EDR_CROWDSTRIKE_ACCESS_ALLOWED_NO_CROWDSTRIKE_DEVICE"
        case .edrCrowdstrikeAccessRevoked: "EDR_CROWDSTRIKE_ACCESS_REVOKED"
        case .edrCrowdstrikeBoxToolsOutdated: "EDR_CROWDSTRIKE_BOX_TOOLS_OUTDATED"
        case .edrCrowdstrikeDeviceDetected: "EDR_CROWDSTRIKE_DEVICE_DETECTED"
        case .edrCrowdstrikeDriveOutdated: "EDR_CROWDSTRIKE_DRIVE_OUTDATED"
        case .edrCrowdstrikeNoBoxTools: "EDR_CROWDSTRIKE_NO_BOX_TOOLS"
        case .emailAliasConfirm: "EMAIL_ALIAS_CONFIRM"
        case .emailAliasPrimary: "EMAIL_ALIAS_PRIMARY"
        case .emailAliasRemove: "EMAIL_ALIAS_REMOVE"
        case .emailUploadDisabled: "EMAIL_UPLOAD_DISABLED"
        case .emailUploadEnabled: "EMAIL_UPLOAD_ENABLED"
        case .enableMultiFactorAuth: "ENABLE_MULTI_FACTOR_AUTH"
        case .enableTwoFactorAuth: "ENABLE_TWO_FACTOR_AUTH"
        case .enterpriseAppAuthorizationUpdate: "ENTERPRISE_APP_AUTHORIZATION_UPDATE"
        case .externalCollabSecuritySettings: "EXTERNAL_COLLAB_SECURITY_SETTINGS"
        case .failedLogin: "FAILED_LOGIN"
        case .favorite: "FAVORITE"
        case .fileMarkedMalicious: "FILE_MARKED_MALICIOUS"
        case .fileRequestCreate: "FILE_REQUEST_CREATE"
        case .fileRequestDelete: "FILE_REQUEST_DELETE"
        case .fileRequestUpdate: "FILE_REQUEST_UPDATE"
        case .fileVersionRestore: "FILE_VERSION_RESTORE"
        case .fileWatermarkedDownload: "FILE_WATERMARKED_DOWNLOAD"
        case .groupAddItem: "GROUP_ADD_ITEM"
        case .groupAddUser: "GROUP_ADD_USER"
        case .groupAdminCreated: "GROUP_ADMIN_CREATED"
        case .groupAdminDeleted: "GROUP_ADMIN_DELETED"
        case .groupAdminPermissionsUpdated: "GROUP_ADMIN_PERMISSIONS_UPDATED"
        case .groupCreation: "GROUP_CREATION"
        case .groupDeletion: "GROUP_DELETION"
        case .groupEdited: "GROUP_EDITED"
        case .groupRemoveItem: "GROUP_REMOVE_ITEM"
        case .groupRemoveUser: "GROUP_REMOVE_USER"
        case .illegalItemOwnershipTransferByUser: "ILLEGAL_ITEM_OWNERSHIP_TRANSFER_BY_USER"
        case .itemAssociationCreated: "ITEM_ASSOCIATION_CREATED"
        case .itemAssociationDeleted: "ITEM_ASSOCIATION_DELETED"
        case .itemAssociationUpdated: "ITEM_ASSOCIATION_UPDATED"
        case .itemCopy: "ITEM_COPY"
        case .itemCreate: "ITEM_CREATE"
        case .itemDownload: "ITEM_DOWNLOAD"
        case .itemEmailSend: "ITEM_EMAIL_SEND"
        case .itemMakeCurrentVersion: "ITEM_MAKE_CURRENT_VERSION"
        case .itemModify: "ITEM_MODIFY"
        case .itemMove: "ITEM_MOVE"
        case .itemOpen: "ITEM_OPEN"
        case .itemPreview: "ITEM_PREVIEW"
        case .itemRename: "ITEM_RENAME"
        case .itemShared: "ITEM_SHARED"
        case .itemSharedCreate: "ITEM_SHARED_CREATE"
        case .itemSharedUnshare: "ITEM_SHARED_UNSHARE"
        case .itemSharedUpdate: "ITEM_SHARED_UPDATE"
        case .itemSync: "ITEM_SYNC"
        case .itemTrash: "ITEM_TRASH"
        case .itemUndeleteViaTrash: "ITEM_UNDELETE_VIA_TRASH"
        case .itemUnsync: "ITEM_UNSYNC"
        case .itemUpload: "ITEM_UPLOAD"
        case .legalHoldAssignmentCreate: "LEGAL_HOLD_ASSIGNMENT_CREATE"
        case .legalHoldAssignmentDelete: "LEGAL_HOLD_ASSIGNMENT_DELETE"
        case .legalHoldPolicyCreate: "LEGAL_HOLD_POLICY_CREATE"
        case .legalHoldPolicyDelete: "LEGAL_HOLD_POLICY_DELETE"
        case .legalHoldPolicyUpdate: "LEGAL_HOLD_POLICY_UPDATE"
        case .lock: "LOCK"
        case .lockCreate: "LOCK_CREATE"
        case .lockDestroy: "LOCK_DESTROY"
        case .login: "LOGIN"
        case .masterInviteAccept: "MASTER_INVITE_ACCEPT"
        case .masterInviteReject: "MASTER_INVITE_REJECT"
        case .metadataCascadePolicyApply: "METADATA_CASCADE_POLICY_APPLY"
        case .metadataCascadePolicyCreate: "METADATA_CASCADE_POLICY_CREATE"
        case .metadataInstanceCopy: "METADATA_INSTANCE_COPY"
        case .metadataInstanceCreate: "METADATA_INSTANCE_CREATE"
        case .metadataInstanceDelete: "METADATA_INSTANCE_DELETE"
        case .metadataInstanceUpdate: "METADATA_INSTANCE_UPDATE"
        case .metadataTemplateCreate: "METADATA_TEMPLATE_CREATE"
        case .metadataTemplateDelete: "METADATA_TEMPLATE_DELETE"
        case .metadataTemplateUpdate: "METADATA_TEMPLATE_UPDATE"
        case .move: "MOVE"
        case .newUser: "NEW_USER"
        case .oauth2AccessTokenRevoke: "OAUTH2_ACCESS_TOKEN_REVOKE"
        case .oauth2RefreshTokenRevoke: "OAUTH2_REFRESH_TOKEN_REVOKE"
        case .preview: "PREVIEW"
        case .removeDeviceAssociation: "REMOVE_DEVICE_ASSOCIATION"
        case .removeLoginActivityDevice: "REMOVE_LOGIN_ACTIVITY_DEVICE"
        case .rename: "RENAME"
        case .retentionPolicyAssignmentAdd: "RETENTION_POLICY_ASSIGNMENT_ADD"
        case .share: "SHARE"
        case .sharedLinkOneTimePasscodeAccess: "SHARED_LINK_ONE_TIME_PASSCODE_ACCESS"
        case .sharedLinkOneTimePasscodeChallenge: "SHARED_LINK_ONE_TIME_PASSCODE_CHALLENGE"
        case .sharedLinkRedirectOutOfSharedContext: "SHARED_LINK_REDIRECT_OUT_OF_SHARED_CONTEXT"
        case .sharedLinkSend: "SHARED_LINK_SEND"
        case .shareExpiration: "SHARE_EXPIRATION"
        case .shieldAccessPolicyCreated: "SHIELD_ACCESS_POLICY_CREATED"
        case .shieldAccessPolicyDeleted: "SHIELD_ACCESS_POLICY_DELETED"
        case .shieldAccessPolicyUpdated: "SHIELD_ACCESS_POLICY_UPDATED"
        case .shieldAlert: "SHIELD_ALERT"
        case .shieldDownloadBlocked: "SHIELD_DOWNLOAD_BLOCKED"
        case .shieldExternalCollabAccessBlocked: "SHIELD_EXTERNAL_COLLAB_ACCESS_BLOCKED"
        case .shieldExternalCollabAccessBlockedMissingJustification: "SHIELD_EXTERNAL_COLLAB_ACCESS_BLOCKED_MISSING_JUSTIFICATION"
        case .shieldExternalCollabAccessJustified: "SHIELD_EXTERNAL_COLLAB_ACCESS_JUSTIFIED"
        case .shieldExternalCollabInviteBlocked: "SHIELD_EXTERNAL_COLLAB_INVITE_BLOCKED"
        case .shieldExternalCollabInviteBlockedMissingJustification: "SHIELD_EXTERNAL_COLLAB_INVITE_BLOCKED_MISSING_JUSTIFICATION"
        case .shieldExternalCollabInviteJustified: "SHIELD_EXTERNAL_COLLAB_INVITE_JUSTIFIED"
        case .shieldInformationBarrierCollabBlocked: "SHIELD_INFORMATION_BARRIER_COLLAB_BLOCKED"
        case .shieldInformationBarrierDisabled: "SHIELD_INFORMATION_BARRIER_DISABLED"
        case .shieldInformationBarrierEnabled: "SHIELD_INFORMATION_BARRIER_ENABLED"
        case .shieldInformationBarrierGroupAddUserBlocked: "SHIELD_INFORMATION_BARRIER_GROUP_ADD_USER_BLOCKED"
        case .shieldInformationBarrierItemCopyBlocked: "SHIELD_INFORMATION_BARRIER_ITEM_COPY_BLOCKED"
        case .shieldInformationBarrierItemMoveBlocked: "SHIELD_INFORMATION_BARRIER_ITEM_MOVE_BLOCKED"
        case .shieldInformationBarrierItemOwnerTransferBlocked: "SHIELD_INFORMATION_BARRIER_ITEM_OWNER_TRANSFER_BLOCKED"
        case .shieldInformationBarrierPending: "SHIELD_INFORMATION_BARRIER_PENDING"
        case .shieldInformationBarrierSharedItemAccessBlocked: "SHIELD_INFORMATION_BARRIER_SHARED_ITEM_ACCESS_BLOCKED"
        case .shieldJustificationApproval: "SHIELD_JUSTIFICATION_APPROVAL"
        case .shieldPreviewBlocked: "SHIELD_PREVIEW_BLOCKED"
        case .shieldSharedLinkAccessBlocked: "SHIELD_SHARED_LINK_ACCESS_BLOCKED"
        case .shieldSharedLinkStatusRestrictedOnCreate: "SHIELD_SHARED_LINK_STATUS_RESTRICTED_ON_CREATE"
        case .shieldSharedLinkStatusRestrictedOnUpdate: "SHIELD_SHARED_LINK_STATUS_RESTRICTED_ON_UPDATE"
        case .signDocumentAssigned: "SIGN_DOCUMENT_ASSIGNED"
        case .signDocumentCancelled: "SIGN_DOCUMENT_CANCELLED"
        case .signDocumentCompleted: "SIGN_DOCUMENT_COMPLETED"
        case .signDocumentConverted: "SIGN_DOCUMENT_CONVERTED"
        case .signDocumentCreated: "SIGN_DOCUMENT_CREATED"
        case .signDocumentDeclined: "SIGN_DOCUMENT_DECLINED"
        case .signDocumentExpired: "SIGN_DOCUMENT_EXPIRED"
        case .signDocumentSigned: "SIGN_DOCUMENT_SIGNED"
        case .signDocumentViewedBySigned: "SIGN_DOCUMENT_VIEWED_BY_SIGNED"
        case .signDocumentViewedBySigner: "SIGN_DOCUMENT_VIEWED_BY_SIGNER"
        case .signerDownloaded: "SIGNER_DOWNLOADED"
        case .signerForwarded: "SIGNER_FORWARDED"
        case .storageExpiration: "STORAGE_EXPIRATION"
        case .tagItemCreate: "TAG_ITEM_CREATE"
        case .taskAssignmentCreate: "TASK_ASSIGNMENT_CREATE"
        case .taskAssignmentDelete: "TASK_ASSIGNMENT_DELETE"
        case .taskAssignmentUpdate: "TASK_ASSIGNMENT_UPDATE"
        case .taskCreate: "TASK_CREATE"
        case .taskUpdate: "TASK_UPDATE"
        case .termsOfServiceAccept: "TERMS_OF_SERVICE_ACCEPT"
        case .termsOfServiceReject: "TERMS_OF_SERVICE_REJECT"
        case .undelete: "UNDELETE"
        case .unfavorite: "UNFAVORITE"
        case .unlock: "UNLOCK"
        case .unshare: "UNSHARE"
        case .updateCollaborationExpiration: "UPDATE_COLLABORATION_EXPIRATION"
        case .updateShareExpiration: "UPDATE_SHARE_EXPIRATION"
        case .upload: "UPLOAD"
        case .userAuthenticateOauth2AccessTokenCreate: "USER_AUTHENTICATE_OAUTH2_ACCESS_TOKEN_CREATE"
        case .watermarkLabelCreate: "WATERMARK_LABEL_CREATE"
        case .watermarkLabelDelete: "WATERMARK_LABEL_DELETE"
        case .workflowAutomationCreate: "WORKFLOW_AUTOMATION_CREATE"
        case .workflowAutomationDelete: "WORKFLOW_AUTOMATION_DELETE"
        case .workflowAutomationUpdate: "WORKFLOW_AUTOMATION_UPDATE"
        case .other(let value): value
        }
    }
}

extension Box.Event {
    public enum EventType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accessGranted
        case accessRevoked
        case addDeviceAssociation
        case addLoginActivityDevice
        case adminLogin
        case advancedFolderSettingsUpdate
        case aiSecurityDetection
        case annotationv2Create
        case annotationv2Delete
        case annotationv2Edit
        case applicationCreated
        case applicationPublicKeyAdded
        case applicationPublicKeyDeleted
        case boxAiUserFailedRequest
        case boxAiUserRequest
        case changeAdminRole
        case changeFolderPermission
        case collaborationAccept
        case collaborationExpiration
        case collaborationInvite
        case collaborationRemove
        case collaborationRoleChange
        case collabAddCollaborator
        case collabInviteCollaborator
        case collabRemoveCollaborator
        case collabRoleChange
        case collectionCreate
        case collectionDelete
        case collectionItemCreate
        case collectionItemDelete
        case collectionItemUpdate
        case collectionUpdate
        case commentCreate
        case commentDelete
        case commentEdit
        case contentAccess
        case contentRecoveryReportCreate
        case contentRecoveryReportDelete
        case contentRecoveryReportInitiate
        case contentWorkflowAbnormalDownloadActivity
        case contentWorkflowAutomationAdd
        case contentWorkflowAutomationDelete
        case contentWorkflowPolicyAdd
        case contentWorkflowSharingPolicyViolation
        case contentWorkflowUploadPolicyViolation
        case copy
        case dataRetentionCreateRetention
        case dataRetentionRemoveRetention
        case delete
        case deleteUser
        case deviceTrustCheckFailed
        case disableMultiFactorAuth
        case download
        case edit
        case editUser
        case edrCrowdstrikeAccessAllowedNoCrowdstrikeDevice
        case edrCrowdstrikeAccessRevoked
        case edrCrowdstrikeBoxToolsOutdated
        case edrCrowdstrikeDeviceDetected
        case edrCrowdstrikeDriveOutdated
        case edrCrowdstrikeNoBoxTools
        case emailAliasConfirm
        case emailAliasPrimary
        case emailAliasRemove
        case emailUploadDisabled
        case emailUploadEnabled
        case enableMultiFactorAuth
        case enableTwoFactorAuth
        case enterpriseAppAuthorizationUpdate
        case externalCollabSecuritySettings
        case failedLogin
        case favorite
        case fileMarkedMalicious
        case fileRequestCreate
        case fileRequestDelete
        case fileRequestUpdate
        case fileVersionRestore
        case fileWatermarkedDownload
        case groupAddItem
        case groupAddUser
        case groupAdminCreated
        case groupAdminDeleted
        case groupAdminPermissionsUpdated
        case groupCreation
        case groupDeletion
        case groupEdited
        case groupRemoveItem
        case groupRemoveUser
        case illegalItemOwnershipTransferByUser
        case itemAssociationCreated
        case itemAssociationDeleted
        case itemAssociationUpdated
        case itemCopy
        case itemCreate
        case itemDownload
        case itemEmailSend
        case itemMakeCurrentVersion
        case itemModify
        case itemMove
        case itemOpen
        case itemPreview
        case itemRename
        case itemShared
        case itemSharedCreate
        case itemSharedUnshare
        case itemSharedUpdate
        case itemSync
        case itemTrash
        case itemUndeleteViaTrash
        case itemUnsync
        case itemUpload
        case legalHoldAssignmentCreate
        case legalHoldAssignmentDelete
        case legalHoldPolicyCreate
        case legalHoldPolicyDelete
        case legalHoldPolicyUpdate
        case lock
        case lockCreate
        case lockDestroy
        case login
        case masterInviteAccept
        case masterInviteReject
        case metadataCascadePolicyApply
        case metadataCascadePolicyCreate
        case metadataInstanceCopy
        case metadataInstanceCreate
        case metadataInstanceDelete
        case metadataInstanceUpdate
        case metadataTemplateCreate
        case metadataTemplateDelete
        case metadataTemplateUpdate
        case move
        case newUser
        case oauth2AccessTokenRevoke
        case oauth2RefreshTokenRevoke
        case preview
        case removeDeviceAssociation
        case removeLoginActivityDevice
        case rename
        case retentionPolicyAssignmentAdd
        case share
        case sharedLinkOneTimePasscodeAccess
        case sharedLinkOneTimePasscodeChallenge
        case sharedLinkRedirectOutOfSharedContext
        case sharedLinkSend
        case shareExpiration
        case shieldAccessPolicyCreated
        case shieldAccessPolicyDeleted
        case shieldAccessPolicyUpdated
        case shieldAlert
        case shieldDownloadBlocked
        case shieldExternalCollabAccessBlocked
        case shieldExternalCollabAccessBlockedMissingJustification
        case shieldExternalCollabAccessJustified
        case shieldExternalCollabInviteBlocked
        case shieldExternalCollabInviteBlockedMissingJustification
        case shieldExternalCollabInviteJustified
        case shieldInformationBarrierCollabBlocked
        case shieldInformationBarrierDisabled
        case shieldInformationBarrierEnabled
        case shieldInformationBarrierGroupAddUserBlocked
        case shieldInformationBarrierItemCopyBlocked
        case shieldInformationBarrierItemMoveBlocked
        case shieldInformationBarrierItemOwnerTransferBlocked
        case shieldInformationBarrierPending
        case shieldInformationBarrierSharedItemAccessBlocked
        case shieldJustificationApproval
        case shieldPreviewBlocked
        case shieldSharedLinkAccessBlocked
        case shieldSharedLinkStatusRestrictedOnCreate
        case shieldSharedLinkStatusRestrictedOnUpdate
        case signDocumentAssigned
        case signDocumentCancelled
        case signDocumentCompleted
        case signDocumentConverted
        case signDocumentCreated
        case signDocumentDeclined
        case signDocumentExpired
        case signDocumentSigned
        case signDocumentViewedBySigned
        case signDocumentViewedBySigner
        case signerDownloaded
        case signerForwarded
        case storageExpiration
        case tagItemCreate
        case taskAssignmentCreate
        case taskAssignmentDelete
        case taskAssignmentUpdate
        case taskCreate
        case taskUpdate
        case termsOfServiceAccept
        case termsOfServiceReject
        case undelete
        case unfavorite
        case unlock
        case unshare
        case updateCollaborationExpiration
        case updateShareExpiration
        case upload
        case userAuthenticateOauth2AccessTokenCreate
        case watermarkLabelCreate
        case watermarkLabelDelete
        case workflowAutomationCreate
        case workflowAutomationDelete
        case workflowAutomationUpdate
        case other(String)
    }
}

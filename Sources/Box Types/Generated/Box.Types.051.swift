public import Box_Types_1
public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignRequest: Hashable, Sendable, JSON.Coded {
        public var isDocumentPreparationNeeded: Bool?
        public var redirectUrl: String?
        public var declinedRedirectUrl: String?
        public var areTextSignaturesEnabled: Bool?
        public var emailSubject: String?
        public var emailMessage: String?
        public var areRemindersEnabled: Bool?
        public var name: String?
        public var prefillTags: [Box.SignRequestPrefillTag]?
        public var daysValid: Int64?
        public var externalId: String?
        public var templateId: String?
        public var externalSystemName: String?
        public var requestFlow: String?
        public var type: String?
        public var sourceFiles: [Box.FileBase?]?
        public var signers: [Box.SignRequestSigner]?
        public var signatureColor: String?
        public var id: String?
        public var prepareUrl: String?
        public var signingLog: Box.SignRequest.SigningLog?
        public var status: Box.SignRequest.Status?
        public var signFiles: Box.SignRequest.SignFiles?
        public var autoExpireAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var parentFolder: Box.SignRequest.ParentFolder?
        public var collaboratorLevel: String?
        public var shortId: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var finishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var errorCode: String?
        public var senderEmail: String?
        public var senderId: Int64?

        public init(
            isDocumentPreparationNeeded: Bool? = nil,
            redirectUrl: String? = nil,
            declinedRedirectUrl: String? = nil,
            areTextSignaturesEnabled: Bool? = nil,
            emailSubject: String? = nil,
            emailMessage: String? = nil,
            areRemindersEnabled: Bool? = nil,
            name: String? = nil,
            prefillTags: [Box.SignRequestPrefillTag]? = nil,
            daysValid: Int64? = nil,
            externalId: String? = nil,
            templateId: String? = nil,
            externalSystemName: String? = nil,
            requestFlow: String? = nil,
            type: String? = nil,
            sourceFiles: [Box.FileBase?]? = nil,
            signers: [Box.SignRequestSigner]? = nil,
            signatureColor: String? = nil,
            id: String? = nil,
            prepareUrl: String? = nil,
            signingLog: Box.SignRequest.SigningLog? = nil,
            status: Box.SignRequest.Status? = nil,
            signFiles: Box.SignRequest.SignFiles? = nil,
            autoExpireAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            parentFolder: Box.SignRequest.ParentFolder? = nil,
            collaboratorLevel: String? = nil,
            shortId: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            finishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            errorCode: String? = nil,
            senderEmail: String? = nil,
            senderId: Int64? = nil
        ) {
            self.isDocumentPreparationNeeded = isDocumentPreparationNeeded
            self.redirectUrl = redirectUrl
            self.declinedRedirectUrl = declinedRedirectUrl
            self.areTextSignaturesEnabled = areTextSignaturesEnabled
            self.emailSubject = emailSubject
            self.emailMessage = emailMessage
            self.areRemindersEnabled = areRemindersEnabled
            self.name = name
            self.prefillTags = prefillTags
            self.daysValid = daysValid
            self.externalId = externalId
            self.templateId = templateId
            self.externalSystemName = externalSystemName
            self.requestFlow = requestFlow
            self.type = type
            self.sourceFiles = sourceFiles
            self.signers = signers
            self.signatureColor = signatureColor
            self.id = id
            self.prepareUrl = prepareUrl
            self.signingLog = signingLog
            self.status = status
            self.signFiles = signFiles
            self.autoExpireAt = autoExpireAt
            self.parentFolder = parentFolder
            self.collaboratorLevel = collaboratorLevel
            self.shortId = shortId
            self.createdAt = createdAt
            self.finishedAt = finishedAt
            self.errorCode = errorCode
            self.senderEmail = senderEmail
            self.senderId = senderId
        }
    }
}

extension Box.SignRequest.SigningLog.TypeValue {
    public var description: String { rawValue }
}

extension Box.SignRequest.SigningLog.FileVersion.TypeValue {
    public var description: String { rawValue }
}

extension Box.SignRequest.SigningLog.FileVersion {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileVersion = "file_version"
    }
}

extension Box.SignRequest.SigningLog {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case file
    }
}

extension Box.SignRequest.SigningLog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileVersion: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.SignRequest.SigningLog.FileVersion.TypeValue
        public var sha1: String?

        public init(id: String, sha1: String? = nil) {
            self.id = id
            self.sha1 = sha1
            self.type = .fileVersion
        }

        private init(id: String, type: Box.SignRequest.SigningLog.FileVersion.TypeValue, sha1: String?) {
            self.id = id
            self.type = type
            self.sha1 = sha1
        }
    }
}

extension Box.SignRequest.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "converting": .converting
            case "created": .created
            case "sent": .sent
            case "viewed": .viewed
            case "signed": .signed
            case "cancelled": .cancelled
            case "declined": .declined
            case "error": .error
            case "error_converting": .errorConverting
            case "error_sending": .errorSending
            case "expired": .expired
            case "finalizing": .finalizing
            case "error_finalizing": .errorFinalizing
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .converting: "converting"
        case .created: "created"
        case .sent: "sent"
        case .viewed: "viewed"
        case .signed: "signed"
        case .cancelled: "cancelled"
        case .declined: "declined"
        case .error: "error"
        case .errorConverting: "error_converting"
        case .errorSending: "error_sending"
        case .expired: "expired"
        case .finalizing: "finalizing"
        case .errorFinalizing: "error_finalizing"
        case .other(let value): value
        }
    }
}

extension Box.SignRequest.ParentFolder.TypeValue {
    public var description: String { rawValue }
}

extension Box.SignRequest.ParentFolder {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case folder
    }
}

extension Box.SignRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SigningLog: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.SignRequest.SigningLog.TypeValue
        public var etag: String?
        public var sequenceId: String?
        public var name: String?
        public var sha1: String?
        public var fileVersion: Box.SignRequest.SigningLog.FileVersion?

        public init(id: String, etag: String? = nil, sequenceId: String? = nil, name: String? = nil, sha1: String? = nil, fileVersion: Box.SignRequest.SigningLog.FileVersion? = nil) {
            self.id = id
            self.etag = etag
            self.sequenceId = sequenceId
            self.name = name
            self.sha1 = sha1
            self.fileVersion = fileVersion
            self.type = .file
        }

        private init(id: String, type: Box.SignRequest.SigningLog.TypeValue, etag: String?, sequenceId: String?, name: String?, sha1: String?, fileVersion: Box.SignRequest.SigningLog.FileVersion?) {
            self.id = id
            self.type = type
            self.etag = etag
            self.sequenceId = sequenceId
            self.name = name
            self.sha1 = sha1
            self.fileVersion = fileVersion
        }
    }
}

extension Box.SignRequest {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case converting
        case created
        case sent
        case viewed
        case signed
        case cancelled
        case declined
        case error
        case errorConverting
        case errorSending
        case expired
        case finalizing
        case errorFinalizing
        case other(String)
    }
}

extension Box.SignRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignFiles: Hashable, Sendable, JSON.Coded {
        public var files: [Box.FileMini?]?
        public var isReadyForDownload: Bool?

        public init(files: [Box.FileMini?]? = nil, isReadyForDownload: Bool? = nil) {
            self.files = files
            self.isReadyForDownload = isReadyForDownload
        }
    }
}

extension Box.SignRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ParentFolder: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.SignRequest.ParentFolder.TypeValue
        public var etag: String?
        public var sequenceId: String?
        public var name: String?

        public init(id: String, etag: String? = nil, sequenceId: String? = nil, name: String? = nil) {
            self.id = id
            self.etag = etag
            self.sequenceId = sequenceId
            self.name = name
            self.type = .folder
        }

        private init(id: String, type: Box.SignRequest.ParentFolder.TypeValue, etag: String?, sequenceId: String?, name: String?) {
            self.id = id
            self.type = type
            self.etag = etag
            self.sequenceId = sequenceId
            self.name = name
        }
    }
}

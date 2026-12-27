public import Box_Types_1
public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignTemplate: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var id: String?
        public var name: String?
        public var emailSubject: String?
        public var emailMessage: String?
        public var daysValid: Int64?
        public var parentFolder: Box.SignTemplate.ParentFolder?
        public var sourceFiles: [Box.FileMini?]?
        public var areFieldsLocked: Bool?
        public var areOptionsLocked: Bool?
        public var areRecipientsLocked: Bool?
        public var areEmailSettingsLocked: Bool?
        public var areFilesLocked: Bool?
        public var signers: [Box.TemplateSigner]?
        public var additionalInfo: Box.SignTemplate.AdditionalInfo?
        public var readySignLink: Box.SignTemplate.ReadySignLink?
        public var customBranding: Box.SignTemplate.CustomBranding?
        public var requestFlow: String?

        public init(
            type: String? = nil,
            id: String? = nil,
            name: String? = nil,
            emailSubject: String? = nil,
            emailMessage: String? = nil,
            daysValid: Int64? = nil,
            parentFolder: Box.SignTemplate.ParentFolder? = nil,
            sourceFiles: [Box.FileMini?]? = nil,
            areFieldsLocked: Bool? = nil,
            areOptionsLocked: Bool? = nil,
            areRecipientsLocked: Bool? = nil,
            areEmailSettingsLocked: Bool? = nil,
            areFilesLocked: Bool? = nil,
            signers: [Box.TemplateSigner]? = nil,
            additionalInfo: Box.SignTemplate.AdditionalInfo? = nil,
            readySignLink: Box.SignTemplate.ReadySignLink? = nil,
            customBranding: Box.SignTemplate.CustomBranding? = nil,
            requestFlow: String? = nil
        ) {
            self.type = type
            self.id = id
            self.name = name
            self.emailSubject = emailSubject
            self.emailMessage = emailMessage
            self.daysValid = daysValid
            self.parentFolder = parentFolder
            self.sourceFiles = sourceFiles
            self.areFieldsLocked = areFieldsLocked
            self.areOptionsLocked = areOptionsLocked
            self.areRecipientsLocked = areRecipientsLocked
            self.areEmailSettingsLocked = areEmailSettingsLocked
            self.areFilesLocked = areFilesLocked
            self.signers = signers
            self.additionalInfo = additionalInfo
            self.readySignLink = readySignLink
            self.customBranding = customBranding
            self.requestFlow = requestFlow
        }
    }
}

extension Box.SignTemplate.ParentFolder.TypeValue {
    public var description: String { rawValue }
}

extension Box.SignTemplate.ParentFolder {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case folder
    }
}

extension Box.SignTemplate.AdditionalInfo.NonEditable {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "email_subject": .emailSubject
            case "email_message": .emailMessage
            case "name": .name
            case "days_valid": .daysValid
            case "signers": .signers
            case "source_files": .sourceFiles
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .emailSubject: "email_subject"
        case .emailMessage: "email_message"
        case .name: "name"
        case .daysValid: "days_valid"
        case .signers: "signers"
        case .sourceFiles: "source_files"
        case .other(let value): value
        }
    }
}

extension Box.SignTemplate.AdditionalInfo {
    public enum NonEditable: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case emailSubject
        case emailMessage
        case name
        case daysValid
        case signers
        case sourceFiles
        case other(String)
    }
}

extension Box.SignTemplate.AdditionalInfo {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Required: Hashable, Sendable, JSON.Coded {
        public var signers: [[String]]?

        public init(signers: [[String]]? = nil) {
            self.signers = signers
        }
    }
}

extension Box.SignTemplate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ParentFolder: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.SignTemplate.ParentFolder.TypeValue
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

        private init(id: String, type: Box.SignTemplate.ParentFolder.TypeValue, etag: String?, sequenceId: String?, name: String?) {
            self.id = id
            self.type = type
            self.etag = etag
            self.sequenceId = sequenceId
            self.name = name
        }
    }
}

extension Box.SignTemplate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdditionalInfo: Hashable, Sendable, JSON.Coded {
        public var nonEditable: [Box.SignTemplate.AdditionalInfo.NonEditable]?
        public var required: Box.SignTemplate.AdditionalInfo.Required?

        public init(nonEditable: [Box.SignTemplate.AdditionalInfo.NonEditable]? = nil, required: Box.SignTemplate.AdditionalInfo.Required? = nil) {
            self.nonEditable = nonEditable
            self.required = required
        }
    }
}

extension Box.SignTemplate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReadySignLink: Hashable, Sendable, JSON.Coded {
        public var url: String?
        public var name: String?
        public var instructions: String?
        public var folderId: String?
        public var isNotificationDisabled: Bool?
        public var isActive: Bool?

        public init(url: String? = nil, name: String? = nil, instructions: String? = nil, folderId: String? = nil, isNotificationDisabled: Bool? = nil, isActive: Bool? = nil) {
            self.url = url
            self.name = name
            self.instructions = instructions
            self.folderId = folderId
            self.isNotificationDisabled = isNotificationDisabled
            self.isActive = isActive
        }
    }
}

extension Box.SignTemplate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomBranding: Hashable, Sendable, JSON.Coded {
        public var companyName: String?
        public var logoUri: String?
        public var brandingColor: String?
        public var emailFooterText: String?

        public init(companyName: String? = nil, logoUri: String? = nil, brandingColor: String? = nil, emailFooterText: String? = nil) {
            self.companyName = companyName
            self.logoUri = logoUri
            self.brandingColor = brandingColor
            self.emailFooterText = emailFooterText
        }
    }
}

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
    public struct SignRequests: SignRequests.Interface, Sendable {
        public protocol Interface {
            func cancel(signRequestId: String, _ request: BoxContracts2.SignRequests.Request.Cancel) async throws(Box.Failure) -> Box.SignRequest
            func resend(signRequestId: String) async throws(Box.Failure)
            func get(signRequestId: String) async throws(Box.Failure) -> Box.SignRequest
            func get(_ query: BoxContracts2.SignRequests.Request.GetQuery) async throws(Box.Failure) -> Box.SignRequests
            func create(_ request: BoxContracts2.SignRequests.Request.Create) async throws(Box.Failure) -> Box.SignRequest
        }
    }
}

extension BoxContracts2.SignRequests: HTTP.Interface {}

extension BoxContracts2.SignRequests.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2.0/sign_requests"
        \.signRequestId
        "cancel"
        HTTP.Body.json(BoxContracts2.SignRequests.Request.Cancel.self)
    }
}

extension BoxContracts2.SignRequests.Resend: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2.0/sign_requests"
        \.signRequestId
        "resend"
    }
}

extension BoxContracts2.SignRequests.GetSignRequestId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/sign_requests"
        \.signRequestId
    }
}

extension BoxContracts2.SignRequests.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/sign_requests"
        HTTP.Query.form(BoxContracts2.SignRequests.Request.GetQuery.self)
    }
}

extension BoxContracts2.SignRequests.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2.0/sign_requests"
        HTTP.Body.json(BoxContracts2.SignRequests.Request.Create.self)
    }
}

extension BoxContracts2.SignRequests {
    public enum Request {}
}

extension BoxContracts2.SignRequests.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cancel: Hashable, Sendable, JSON.Coded {
        public var reason: String?

        public init(reason: String? = nil) {
            self.reason = reason
        }
    }
}

extension BoxContracts2.SignRequests.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var marker: String?
        public var limit: Int64?
        public var senders: [String]?
        public var sharedRequests: Bool?

        public init(marker: String? = nil, limit: Int64? = nil, senders: [String]? = nil, sharedRequests: Bool? = nil) {
            self.marker = marker
            self.limit = limit
            self.senders = senders
            self.sharedRequests = sharedRequests
        }
    }
}

extension BoxContracts2.SignRequests.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var signers: [Box.SignRequestCreateSigner]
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
        public var sourceFiles: [Box.FileBase?]?
        public var signatureColor: BoxContracts2.SignRequests.Request.Create.SignatureColor?
        public var parentFolder: BoxContracts2.SignRequests.Request.Create.ParentFolder?

        public init(
            signers: [Box.SignRequestCreateSigner],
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
            sourceFiles: [Box.FileBase?]? = nil,
            signatureColor: BoxContracts2.SignRequests.Request.Create.SignatureColor? = nil,
            parentFolder: BoxContracts2.SignRequests.Request.Create.ParentFolder? = nil
        ) {
            self.signers = signers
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
            self.sourceFiles = sourceFiles
            self.signatureColor = signatureColor
            self.parentFolder = parentFolder
        }
    }
}

extension BoxContracts2.SignRequests.Request.Create.SignatureColor {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "blue": .blue
            case "black": .black
            case "red": .red
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .blue: "blue"
        case .black: "black"
        case .red: "red"
        case .other(let value): value
        }
    }
}

extension BoxContracts2.SignRequests.Request.Create.ParentFolder.TypeValue {
    public var description: String { rawValue }
}

extension BoxContracts2.SignRequests.Request.Create.ParentFolder {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case folder
    }
}

extension BoxContracts2.SignRequests.Request.Create {
    public enum SignatureColor: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case blue
        case black
        case red
        case other(String)
    }
}

extension BoxContracts2.SignRequests.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ParentFolder: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: BoxContracts2.SignRequests.Request.Create.ParentFolder.TypeValue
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

        private init(id: String, type: BoxContracts2.SignRequests.Request.Create.ParentFolder.TypeValue, etag: String?, sequenceId: String?, name: String?) {
            self.id = id
            self.type = type
            self.etag = etag
            self.sequenceId = sequenceId
            self.name = name
        }
    }
}

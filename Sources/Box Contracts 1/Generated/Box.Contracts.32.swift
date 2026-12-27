public import Box_Types
public import Box_Types_1
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension BoxContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FileRequests: FileRequests.Interface, Sendable {
        public protocol Interface {
            func get(fileRequestId: String) async throws(Box.Failure) -> Box.FileRequest
            func update(
                fileRequestId: String,
                _ headers: BoxContracts1.FileRequests.Request.UpdateHeaders,
                _ request: BoxContracts1.FileRequests.Request.Update
            ) async throws(Box.Failure) -> Box.FileRequest
            func delete(fileRequestId: String) async throws(Box.Failure)
            func copy(fileRequestId: String, _ request: BoxContracts1.FileRequests.Request.Copy) async throws(Box.Failure) -> Box.FileRequest
        }
    }
}

extension BoxContracts1.FileRequests: HTTP.Interface {}

extension BoxContracts1.FileRequests.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/file_requests"
        \.fileRequestId
    }
}

extension BoxContracts1.FileRequests.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2.0/file_requests"
        \.fileRequestId
        HTTP.Header.record(BoxContracts1.FileRequests.Request.UpdateHeaders.self)
        HTTP.Body.json(BoxContracts1.FileRequests.Request.Update.self)
    }
}

extension BoxContracts1.FileRequests.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2.0/file_requests"
        \.fileRequestId
    }
}

extension BoxContracts1.FileRequests.Copy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2.0/file_requests"
        \.fileRequestId
        "copy"
        HTTP.Body.json(BoxContracts1.FileRequests.Request.Copy.self)
    }
}

extension BoxContracts1.FileRequests {
    public enum Request {}
}

extension BoxContracts1.FileRequests.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var ifMatch: String?

        public init(ifMatch: String? = nil) {
            self.ifMatch = ifMatch
        }
    }
}

extension BoxContracts1.FileRequests.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var title: String?
        public var description: String?
        public var status: BoxContracts1.FileRequests.Request.Update.Status?
        public var isEmailRequired: Bool?
        public var isDescriptionRequired: Bool?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            title: String? = nil,
            description: String? = nil,
            status: BoxContracts1.FileRequests.Request.Update.Status? = nil,
            isEmailRequired: Bool? = nil,
            isDescriptionRequired: Bool? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.title = title
            self.description = description
            self.status = status
            self.isEmailRequired = isEmailRequired
            self.isDescriptionRequired = isDescriptionRequired
            self.expiresAt = expiresAt
        }
    }
}

extension BoxContracts1.FileRequests.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Copy: Hashable, Sendable, JSON.Coded {
        public var folder: BoxContracts1.FileRequests.Request.Copy.Folder
        public var title: String?
        public var description: String?
        public var status: BoxContracts1.FileRequests.Request.Copy.Status?
        public var isEmailRequired: Bool?
        public var isDescriptionRequired: Bool?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            folder: BoxContracts1.FileRequests.Request.Copy.Folder,
            title: String? = nil,
            description: String? = nil,
            status: BoxContracts1.FileRequests.Request.Copy.Status? = nil,
            isEmailRequired: Bool? = nil,
            isDescriptionRequired: Bool? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.folder = folder
            self.title = title
            self.description = description
            self.status = status
            self.isEmailRequired = isEmailRequired
            self.isDescriptionRequired = isDescriptionRequired
            self.expiresAt = expiresAt
        }
    }
}

extension BoxContracts1.FileRequests.Request.UpdateHeaders {
    public static var names: [String] { ["if-match"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(ifMatch: values.ifMatch)
    }

    public var values: Values { .init(ifMatch: ifMatch) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension BoxContracts1.FileRequests.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("if-match")
        public var ifMatch: String?

        public init(ifMatch: String? = nil) {
            self.ifMatch = ifMatch
        }
    }
}

extension BoxContracts1.FileRequests.Request.Update.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .other(let value): value
        }
    }
}

extension BoxContracts1.FileRequests.Request.Update {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}

extension BoxContracts1.FileRequests.Request.Copy.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .other(let value): value
        }
    }
}

extension BoxContracts1.FileRequests.Request.Copy {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}

extension BoxContracts1.FileRequests.Request.Copy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Folder: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: String?

        public init(id: String, type: String? = nil) {
            self.id = id
            self.type = type
        }
    }
}

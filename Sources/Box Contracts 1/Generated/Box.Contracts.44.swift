public import Box_Types
public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension BoxContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Collaborations: Collaborations.Interface, Sendable {
        public protocol Interface {
            func get(collaborationId: String, _ query: BoxContracts1.Collaborations.Request.GetQuery) async throws(Box.Failure) -> Box.Collaboration
            func update(collaborationId: String, _ request: BoxContracts1.Collaborations.Request.Update) async throws(Box.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Box.Collaboration?>
            func delete(collaborationId: String) async throws(Box.Failure)
            func list(_ query: BoxContracts1.Collaborations.Request.ListQuery) async throws(Box.Failure) -> Box.CollaborationsOffsetPaginated
            func create(_ query: BoxContracts1.Collaborations.Request.CreateQuery, _ request: BoxContracts1.Collaborations.Request.Create) async throws(Box.Failure) -> Box.Collaboration
        }
    }
}

extension BoxContracts1.Collaborations: HTTP.Interface {}

extension BoxContracts1.Collaborations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/collaborations"
        \.collaborationId
        HTTP.Query.form(BoxContracts1.Collaborations.Request.GetQuery.self)
    }
}

extension BoxContracts1.Collaborations.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2.0/collaborations"
        \.collaborationId
        HTTP.Body.json(BoxContracts1.Collaborations.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Optional<HTTP.Reply.JSON<Box.Collaboration.Codec>>>, Box.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Optional(HTTP.Reply.JSON(Box.Collaboration.coder))), or: Box.Failure.refusal)
    }
}

extension BoxContracts1.Collaborations.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2.0/collaborations"
        \.collaborationId
    }
}

extension BoxContracts1.Collaborations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/collaborations"
        HTTP.Query.form(BoxContracts1.Collaborations.Request.ListQuery.self)
    }
}

extension BoxContracts1.Collaborations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2.0/collaborations"
        HTTP.Query.form(BoxContracts1.Collaborations.Request.CreateQuery.self)
        HTTP.Body.json(BoxContracts1.Collaborations.Request.Create.self)
    }
}

extension BoxContracts1.Collaborations {
    public enum Request {}
}

extension BoxContracts1.Collaborations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: Box.Joined<String>?

        public init(fields: Box.Joined<String>? = nil) {
            self.fields = fields
        }
    }
}

extension BoxContracts1.Collaborations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var role: BoxContracts1.Collaborations.Request.Update.Role?
        public var status: BoxContracts1.Collaborations.Request.Update.Status?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var canViewPath: Bool?

        public init(
            role: BoxContracts1.Collaborations.Request.Update.Role? = nil,
            status: BoxContracts1.Collaborations.Request.Update.Status? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            canViewPath: Bool? = nil
        ) {
            self.role = role
            self.status = status
            self.expiresAt = expiresAt
            self.canViewPath = canViewPath
        }
    }
}

extension BoxContracts1.Collaborations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public let status: BoxContracts1.Collaborations.Request.ListQuery.Status
        public var fields: Box.Joined<String>?
        public var offset: Int64?
        public var limit: Int64?

        public init(fields: Box.Joined<String>? = nil, offset: Int64? = nil, limit: Int64? = nil) {
            self.fields = fields
            self.offset = offset
            self.limit = limit
            self.status = .pending
        }

        private init(status: BoxContracts1.Collaborations.Request.ListQuery.Status, fields: Box.Joined<String>?, offset: Int64?, limit: Int64?) {
            self.status = status
            self.fields = fields
            self.offset = offset
            self.limit = limit
        }
    }
}

extension BoxContracts1.Collaborations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: Box.Joined<String>?
        public var notify: Bool?

        public init(fields: Box.Joined<String>? = nil, notify: Bool? = nil) {
            self.fields = fields
            self.notify = notify
        }
    }
}

extension BoxContracts1.Collaborations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var item: BoxContracts1.Collaborations.Request.Create.Item
        public var accessibleBy: BoxContracts1.Collaborations.Request.Create.AccessibleBy
        public var role: BoxContracts1.Collaborations.Request.Create.Role
        public var isAccessOnly: Bool?
        public var canViewPath: Bool?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            item: BoxContracts1.Collaborations.Request.Create.Item,
            accessibleBy: BoxContracts1.Collaborations.Request.Create.AccessibleBy,
            role: BoxContracts1.Collaborations.Request.Create.Role,
            isAccessOnly: Bool? = nil,
            canViewPath: Bool? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.item = item
            self.accessibleBy = accessibleBy
            self.role = role
            self.isAccessOnly = isAccessOnly
            self.canViewPath = canViewPath
            self.expiresAt = expiresAt
        }
    }
}

extension BoxContracts1.Collaborations.Request.Update.Role {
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

extension BoxContracts1.Collaborations.Request.Update.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "accepted": .accepted
            case "rejected": .rejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .accepted: "accepted"
        case .rejected: "rejected"
        case .other(let value): value
        }
    }
}

extension BoxContracts1.Collaborations.Request.Update {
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

extension BoxContracts1.Collaborations.Request.Update {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case accepted
        case rejected
        case other(String)
    }
}

extension BoxContracts1.Collaborations.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension BoxContracts1.Collaborations.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pending
    }
}

extension BoxContracts1.Collaborations.Request.Create.Item.TypeValue {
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

extension BoxContracts1.Collaborations.Request.Create.Item {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case file
        case folder
        case other(String)
    }
}

extension BoxContracts1.Collaborations.Request.Create.AccessibleBy.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "user": .user
            case "group": .group
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .user: "user"
        case .group: "group"
        case .other(let value): value
        }
    }
}

extension BoxContracts1.Collaborations.Request.Create.AccessibleBy {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case group
        case other(String)
    }
}

extension BoxContracts1.Collaborations.Request.Create.Role {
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
        case .other(let value): value
        }
    }
}

extension BoxContracts1.Collaborations.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Item: Hashable, Sendable, JSON.Coded {
        public var type: BoxContracts1.Collaborations.Request.Create.Item.TypeValue?
        public var id: String?

        public init(type: BoxContracts1.Collaborations.Request.Create.Item.TypeValue? = nil, id: String? = nil) {
            self.type = type
            self.id = id
        }
    }
}

extension BoxContracts1.Collaborations.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessibleBy: Hashable, Sendable, JSON.Coded {
        public var type: BoxContracts1.Collaborations.Request.Create.AccessibleBy.TypeValue
        public var id: String?
        public var login: String?

        public init(type: BoxContracts1.Collaborations.Request.Create.AccessibleBy.TypeValue, id: String? = nil, login: String? = nil) {
            self.type = type
            self.id = id
            self.login = login
        }
    }
}

extension BoxContracts1.Collaborations.Request.Create {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case editor
        case viewer
        case previewer
        case uploader
        case previewerUploader
        case viewerUploader
        case coOwner
        case other(String)
    }
}

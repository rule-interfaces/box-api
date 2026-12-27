public import Box_Types
public import Box_Types_1
public import Coder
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
    public struct WebLinks: WebLinks.Interface, Sendable {
        public protocol Interface {
            var trash: BoxContracts1.WebLinks.Trash { get }
            func getSharedLink(webLinkId: String) async throws(Box.Failure) -> Box.WebLink
            func updateSharedLink(webLinkId: String, _ request: BoxContracts1.WebLinks.Request.UpdateSharedLink) async throws(Box.Failure) -> Box.WebLink
            func create(_ request: BoxContracts1.WebLinks.Request.Create) async throws(Box.Failure) -> Box.WebLink
            func get(webLinkId: String, _ headers: BoxContracts1.WebLinks.Request.GetHeaders) async throws(Box.Failure) -> Box.WebLink
            func restore(
                webLinkId: String,
                _ query: BoxContracts1.WebLinks.Request.RestoreQuery,
                _ request: BoxContracts1.WebLinks.Request.Restore
            ) async throws(Box.Failure) -> Box.TrashWebLinkRestored
            func update(webLinkId: String, _ request: BoxContracts1.WebLinks.Request.Update) async throws(Box.Failure) -> Box.WebLink
            func delete(webLinkId: String) async throws(Box.Failure)
        }
    }
}

extension BoxContracts1.WebLinks: HTTP.Interface {}

extension BoxContracts1.WebLinks.GetSharedLink: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/web_links"
        \.webLinkId
        HTTP.Query.Pair("fields", "shared_link")
    }
}

extension BoxContracts1.WebLinks.UpdateSharedLink: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2.0/web_links"
        \.webLinkId
        HTTP.Query.Pair("fields", "shared_link")
        HTTP.Body.json(BoxContracts1.WebLinks.Request.UpdateSharedLink.self)
    }
}

extension BoxContracts1.WebLinks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2.0/web_links"
        HTTP.Body.json(BoxContracts1.WebLinks.Request.Create.self)
    }
}

extension BoxContracts1.WebLinks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/web_links"
        \.webLinkId
        HTTP.Header.record(BoxContracts1.WebLinks.Request.GetHeaders.self)
    }
}

extension BoxContracts1.WebLinks.Restore: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2.0/web_links"
        \.webLinkId
        HTTP.Query.form(BoxContracts1.WebLinks.Request.RestoreQuery.self)
        HTTP.Body.json(BoxContracts1.WebLinks.Request.Restore.self)
    }
}

extension BoxContracts1.WebLinks.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2.0/web_links"
        \.webLinkId
        HTTP.Body.json(BoxContracts1.WebLinks.Request.Update.self)
    }
}

extension BoxContracts1.WebLinks.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2.0/web_links"
        \.webLinkId
    }
}

extension BoxContracts1.WebLinks {
    public enum Request {}
}

extension BoxContracts1.WebLinks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateSharedLink: Hashable, Sendable, JSON.Coded {
        public var sharedLink: BoxContracts1.WebLinks.Request.UpdateSharedLink.SharedLink?

        public init(sharedLink: BoxContracts1.WebLinks.Request.UpdateSharedLink.SharedLink? = nil) {
            self.sharedLink = sharedLink
        }
    }
}

extension BoxContracts1.WebLinks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var parent: BoxContracts1.WebLinks.Request.Create.Parent
        public var name: String?
        public var description: String?

        public init(url: String, parent: BoxContracts1.WebLinks.Request.Create.Parent, name: String? = nil, description: String? = nil) {
            self.url = url
            self.parent = parent
            self.name = name
            self.description = description
        }
    }
}

extension BoxContracts1.WebLinks.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var boxapi: String?

        public init(boxapi: String? = nil) {
            self.boxapi = boxapi
        }
    }
}

extension BoxContracts1.WebLinks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct RestoreQuery: Hashable, Sendable, Form.Coded {
        public var fields: Box.Joined<String>?

        public init(fields: Box.Joined<String>? = nil) {
            self.fields = fields
        }
    }
}

extension BoxContracts1.WebLinks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Restore: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var parent: BoxContracts1.WebLinks.Request.Restore.Parent?

        public init(name: String? = nil, parent: BoxContracts1.WebLinks.Request.Restore.Parent? = nil) {
            self.name = name
            self.parent = parent
        }
    }
}

extension BoxContracts1.WebLinks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var url: String?
        public var parent: BoxContracts1.WebLinks.Request.Update.Parent?
        public var name: String?
        public var description: String?
        public var sharedLink: BoxContracts1.WebLinks.Request.Update.SharedLink?

        public init(
            url: String? = nil,
            parent: BoxContracts1.WebLinks.Request.Update.Parent? = nil,
            name: String? = nil,
            description: String? = nil,
            sharedLink: BoxContracts1.WebLinks.Request.Update.SharedLink? = nil
        ) {
            self.url = url
            self.parent = parent
            self.name = name
            self.description = description
            self.sharedLink = sharedLink
        }
    }
}

extension BoxContracts1.WebLinks.Request.UpdateSharedLink.SharedLink.Access {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "open": .open
            case "company": .company
            case "collaborators": .collaborators
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .open: "open"
        case .company: "company"
        case .collaborators: "collaborators"
        case .other(let value): value
        }
    }
}

extension BoxContracts1.WebLinks.Request.UpdateSharedLink.SharedLink.OneTimePasscode {
    public static var coder: Box.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["mode"] == .string("allowlist") { return .sharedLinkOtpWritableAllowlist(try Box.SharedLinkOtpWritableAllowlist.coder.parse(json: json)) }
                if json.isObject && json["mode"] == .string("none") { return .sharedLinkOtpWritableNone(try Box.SharedLinkOtpWritableNone.coder.parse(json: json)) }
                if json.isObject && json["mode"] == .string("open") { return .sharedLinkOtpWritableOpen(try Box.SharedLinkOtpWritableOpen.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .sharedLinkOtpWritableNone(let value): try Box.SharedLinkOtpWritableNone.coder.json(value)
                case .sharedLinkOtpWritableOpen(let value): try Box.SharedLinkOtpWritableOpen.coder.json(value)
                case .sharedLinkOtpWritableAllowlist(let value): try Box.SharedLinkOtpWritableAllowlist.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension BoxContracts1.WebLinks.Request.UpdateSharedLink.SharedLink {
    public enum Access: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case company
        case collaborators
        case other(String)
    }
}

extension BoxContracts1.WebLinks.Request.UpdateSharedLink.SharedLink {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Permissions: Hashable, Sendable, JSON.Coded {
        public var canDownload: Bool?
        public var canPreview: Bool?
        public var canEdit: Bool?

        public init(canDownload: Bool? = nil, canPreview: Bool? = nil, canEdit: Bool? = nil) {
            self.canDownload = canDownload
            self.canPreview = canPreview
            self.canEdit = canEdit
        }
    }
}

extension BoxContracts1.WebLinks.Request.UpdateSharedLink.SharedLink {
    public enum OneTimePasscode: Hashable, Sendable, JSON.Coded {
        indirect case sharedLinkOtpWritableNone(Box.SharedLinkOtpWritableNone)
        indirect case sharedLinkOtpWritableOpen(Box.SharedLinkOtpWritableOpen)
        indirect case sharedLinkOtpWritableAllowlist(Box.SharedLinkOtpWritableAllowlist)
        case other(JSON)
    }
}

extension BoxContracts1.WebLinks.Request.UpdateSharedLink {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharedLink: Hashable, Sendable, JSON.Coded {
        public var access: BoxContracts1.WebLinks.Request.UpdateSharedLink.SharedLink.Access?
        public var password: String?
        public var vanityName: String?
        public var unsharedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var permissions: BoxContracts1.WebLinks.Request.UpdateSharedLink.SharedLink.Permissions?
        public var oneTimePasscode: BoxContracts1.WebLinks.Request.UpdateSharedLink.SharedLink.OneTimePasscode?

        public init(
            access: BoxContracts1.WebLinks.Request.UpdateSharedLink.SharedLink.Access? = nil,
            password: String? = nil,
            vanityName: String? = nil,
            unsharedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            permissions: BoxContracts1.WebLinks.Request.UpdateSharedLink.SharedLink.Permissions? = nil,
            oneTimePasscode: BoxContracts1.WebLinks.Request.UpdateSharedLink.SharedLink.OneTimePasscode? = nil
        ) {
            self.access = access
            self.password = password
            self.vanityName = vanityName
            self.unsharedAt = unsharedAt
            self.permissions = permissions
            self.oneTimePasscode = oneTimePasscode
        }
    }
}

extension BoxContracts1.WebLinks.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parent: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension BoxContracts1.WebLinks.Request.GetHeaders {
    public static var names: [String] { ["boxapi"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(boxapi: values.boxapi)
    }

    public var values: Values { .init(boxapi: boxapi) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension BoxContracts1.WebLinks.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var boxapi: String?

        public init(boxapi: String? = nil) {
            self.boxapi = boxapi
        }
    }
}

extension BoxContracts1.WebLinks.Request.Restore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parent: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension BoxContracts1.WebLinks.Request.Update.SharedLink.Access {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "open": .open
            case "company": .company
            case "collaborators": .collaborators
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .open: "open"
        case .company: "company"
        case .collaborators: "collaborators"
        case .other(let value): value
        }
    }
}

extension BoxContracts1.WebLinks.Request.Update.SharedLink.OneTimePasscode {
    public static var coder: Box.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["mode"] == .string("allowlist") { return .sharedLinkOtpWritableAllowlist(try Box.SharedLinkOtpWritableAllowlist.coder.parse(json: json)) }
                if json.isObject && json["mode"] == .string("none") { return .sharedLinkOtpWritableNone(try Box.SharedLinkOtpWritableNone.coder.parse(json: json)) }
                if json.isObject && json["mode"] == .string("open") { return .sharedLinkOtpWritableOpen(try Box.SharedLinkOtpWritableOpen.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .sharedLinkOtpWritableNone(let value): try Box.SharedLinkOtpWritableNone.coder.json(value)
                case .sharedLinkOtpWritableOpen(let value): try Box.SharedLinkOtpWritableOpen.coder.json(value)
                case .sharedLinkOtpWritableAllowlist(let value): try Box.SharedLinkOtpWritableAllowlist.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension BoxContracts1.WebLinks.Request.Update.SharedLink {
    public enum Access: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case company
        case collaborators
        case other(String)
    }
}

extension BoxContracts1.WebLinks.Request.Update.SharedLink {
    public enum OneTimePasscode: Hashable, Sendable, JSON.Coded {
        indirect case sharedLinkOtpWritableNone(Box.SharedLinkOtpWritableNone)
        indirect case sharedLinkOtpWritableOpen(Box.SharedLinkOtpWritableOpen)
        indirect case sharedLinkOtpWritableAllowlist(Box.SharedLinkOtpWritableAllowlist)
        case other(JSON)
    }
}

extension BoxContracts1.WebLinks.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parent: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var userId: String?

        public init(id: String? = nil, userId: String? = nil) {
            self.id = id
            self.userId = userId
        }
    }
}

extension BoxContracts1.WebLinks.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharedLink: Hashable, Sendable, JSON.Coded {
        public var access: BoxContracts1.WebLinks.Request.Update.SharedLink.Access?
        public var password: String?
        public var vanityName: String?
        public var unsharedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var oneTimePasscode: BoxContracts1.WebLinks.Request.Update.SharedLink.OneTimePasscode?

        public init(
            access: BoxContracts1.WebLinks.Request.Update.SharedLink.Access? = nil,
            password: String? = nil,
            vanityName: String? = nil,
            unsharedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            oneTimePasscode: BoxContracts1.WebLinks.Request.Update.SharedLink.OneTimePasscode? = nil
        ) {
            self.access = access
            self.password = password
            self.vanityName = vanityName
            self.unsharedAt = unsharedAt
            self.oneTimePasscode = oneTimePasscode
        }
    }
}

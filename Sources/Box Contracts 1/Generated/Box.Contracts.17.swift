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
    public struct Files: Files.Interface, Sendable {
        public protocol Interface {
            var appItemAssociations: BoxContracts1.Files.AppItemAssociations { get }
            var content: BoxContracts1.Files.Content { get }
            var uploadSessions: BoxContracts1.Files.UploadSessions { get }
            var collaborations: BoxContracts1.Files.Collaborations { get }
            var comments: BoxContracts1.Files.Comments { get }
            var tasks: BoxContracts1.Files.Tasks { get }
            var trash: BoxContracts1.Files.Trash { get }
            var versions: BoxContracts1.Files.Versions { get }
            var metadata: BoxContracts1.Files.Metadata { get }
            var watermark: BoxContracts1.Files.Watermark { get }
            var thumbnailPng: BoxContracts1.Files.ThumbnailPng { get }
            var thumbnailJpg: BoxContracts1.Files.ThumbnailJpg { get }
            func getSharedLink(fileId: String) async throws(Box.Failure) -> Box.FileFull
            func updateSharedLink(fileId: String, _ request: BoxContracts1.Files.Request.UpdateSharedLink) async throws(Box.Failure) -> Box.FileFull
            func get(fileId: String, _ query: BoxContracts1.Files.Request.GetQuery, _ headers: BoxContracts1.Files.Request.GetHeaders) async throws(Box.Failure) -> Box.FileFull
            func restore(fileId: String, _ query: BoxContracts1.Files.Request.RestoreQuery, _ request: BoxContracts1.Files.Request.Restore) async throws(Box.Failure) -> Box.TrashFileRestored
            func update(
                fileId: String,
                _ query: BoxContracts1.Files.Request.UpdateQuery,
                _ headers: BoxContracts1.Files.Request.UpdateHeaders,
                _ request: BoxContracts1.Files.Request.Update
            ) async throws(Box.Failure) -> Box.FileFull
            func delete(fileId: String, _ headers: BoxContracts1.Files.Request.DeleteHeaders) async throws(Box.Failure)
            func uploadSessionsFileId(fileId: String, _ request: BoxContracts1.Files.Request.UploadSessionsFileId) async throws(Box.Failure) -> Box.UploadSession
            func copy(fileId: String, _ query: BoxContracts1.Files.Request.CopyQuery, _ request: BoxContracts1.Files.Request.Copy) async throws(Box.Failure) -> Box.FileFull
        }
    }
}

extension BoxContracts1.Files: HTTP.Interface {}

extension BoxContracts1.Files.GetSharedLink: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/files"
        \.fileId
        HTTP.Query.Pair("fields", "shared_link")
    }
}

extension BoxContracts1.Files.UpdateSharedLink: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2.0/files"
        \.fileId
        HTTP.Query.Pair("fields", "shared_link")
        HTTP.Body.json(BoxContracts1.Files.Request.UpdateSharedLink.self)
    }
}

extension BoxContracts1.Files.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/files"
        \.fileId
        HTTP.Query.form(BoxContracts1.Files.Request.GetQuery.self)
        HTTP.Header.record(BoxContracts1.Files.Request.GetHeaders.self)
    }
}

extension BoxContracts1.Files.Restore: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2.0/files"
        \.fileId
        HTTP.Query.form(BoxContracts1.Files.Request.RestoreQuery.self)
        HTTP.Body.json(BoxContracts1.Files.Request.Restore.self)
    }
}

extension BoxContracts1.Files.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2.0/files"
        \.fileId
        HTTP.Query.form(BoxContracts1.Files.Request.UpdateQuery.self)
        HTTP.Header.record(BoxContracts1.Files.Request.UpdateHeaders.self)
        HTTP.Body.json(BoxContracts1.Files.Request.Update.self)
    }
}

extension BoxContracts1.Files.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2.0/files"
        \.fileId
        HTTP.Header.record(BoxContracts1.Files.Request.DeleteHeaders.self)
    }
}

extension BoxContracts1.Files.UploadSessionsFileId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/2.0/files"
        \.fileId
        "upload_sessions"
        HTTP.Body.json(BoxContracts1.Files.Request.UploadSessionsFileId.self)
        HTTP.Target.Origin("https://upload.box.com")
    }
}

extension BoxContracts1.Files.Copy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2.0/files"
        \.fileId
        "copy"
        HTTP.Query.form(BoxContracts1.Files.Request.CopyQuery.self)
        HTTP.Body.json(BoxContracts1.Files.Request.Copy.self)
    }
}

extension BoxContracts1.Files {
    public enum Request {}
}

extension BoxContracts1.Files.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateSharedLink: Hashable, Sendable, JSON.Coded {
        public var sharedLink: BoxContracts1.Files.Request.UpdateSharedLink.SharedLink?

        public init(sharedLink: BoxContracts1.Files.Request.UpdateSharedLink.SharedLink? = nil) {
            self.sharedLink = sharedLink
        }
    }
}

extension BoxContracts1.Files.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: Box.Joined<String>?

        public init(fields: Box.Joined<String>? = nil) {
            self.fields = fields
        }
    }
}

extension BoxContracts1.Files.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var ifNoneMatch: String?
        public var boxapi: String?
        public var xRepHints: String?

        public init(ifNoneMatch: String? = nil, boxapi: String? = nil, xRepHints: String? = nil) {
            self.ifNoneMatch = ifNoneMatch
            self.boxapi = boxapi
            self.xRepHints = xRepHints
        }
    }
}

extension BoxContracts1.Files.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct RestoreQuery: Hashable, Sendable, Form.Coded {
        public var fields: Box.Joined<String>?

        public init(fields: Box.Joined<String>? = nil) {
            self.fields = fields
        }
    }
}

extension BoxContracts1.Files.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Restore: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var parent: BoxContracts1.Files.Request.Restore.Parent?

        public init(name: String? = nil, parent: BoxContracts1.Files.Request.Restore.Parent? = nil) {
            self.name = name
            self.parent = parent
        }
    }
}

extension BoxContracts1.Files.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var fields: Box.Joined<String>?

        public init(fields: Box.Joined<String>? = nil) {
            self.fields = fields
        }
    }
}

extension BoxContracts1.Files.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var ifMatch: String?

        public init(ifMatch: String? = nil) {
            self.ifMatch = ifMatch
        }
    }
}

extension BoxContracts1.Files.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var description: String?
        public var parent: BoxContracts1.Files.Request.Update.Parent?
        public var sharedLink: BoxContracts1.Files.Request.Update.SharedLink?
        public var lock: BoxContracts1.Files.Request.Update.Lock?
        public var dispositionAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var permissions: BoxContracts1.Files.Request.Update.Permissions?
        public var collections: [BoxContracts1.Files.Request.Update.Collections]?
        public var tags: [String]?

        public init(
            name: String? = nil,
            description: String? = nil,
            parent: BoxContracts1.Files.Request.Update.Parent? = nil,
            sharedLink: BoxContracts1.Files.Request.Update.SharedLink? = nil,
            lock: BoxContracts1.Files.Request.Update.Lock? = nil,
            dispositionAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            permissions: BoxContracts1.Files.Request.Update.Permissions? = nil,
            collections: [BoxContracts1.Files.Request.Update.Collections]? = nil,
            tags: [String]? = nil
        ) {
            self.name = name
            self.description = description
            self.parent = parent
            self.sharedLink = sharedLink
            self.lock = lock
            self.dispositionAt = dispositionAt
            self.permissions = permissions
            self.collections = collections
            self.tags = tags
        }
    }
}

extension BoxContracts1.Files.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var ifMatch: String?

        public init(ifMatch: String? = nil) {
            self.ifMatch = ifMatch
        }
    }
}

extension BoxContracts1.Files.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UploadSessionsFileId: Hashable, Sendable, JSON.Coded {
        public var fileSize: Int64
        public var fileName: String?

        public init(fileSize: Int64, fileName: String? = nil) {
            self.fileSize = fileSize
            self.fileName = fileName
        }
    }
}

extension BoxContracts1.Files.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CopyQuery: Hashable, Sendable, Form.Coded {
        public var fields: Box.Joined<String>?

        public init(fields: Box.Joined<String>? = nil) {
            self.fields = fields
        }
    }
}

extension BoxContracts1.Files.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Copy: Hashable, Sendable, JSON.Coded {
        public var parent: BoxContracts1.Files.Request.Copy.Parent
        public var name: String?
        public var version: String?

        public init(parent: BoxContracts1.Files.Request.Copy.Parent, name: String? = nil, version: String? = nil) {
            self.parent = parent
            self.name = name
            self.version = version
        }
    }
}

extension BoxContracts1.Files.Request.UpdateSharedLink.SharedLink.Access {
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

extension BoxContracts1.Files.Request.UpdateSharedLink.SharedLink.OneTimePasscode {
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

extension BoxContracts1.Files.Request.UpdateSharedLink.SharedLink {
    public enum Access: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case company
        case collaborators
        case other(String)
    }
}

extension BoxContracts1.Files.Request.UpdateSharedLink.SharedLink {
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

extension BoxContracts1.Files.Request.UpdateSharedLink.SharedLink {
    public enum OneTimePasscode: Hashable, Sendable, JSON.Coded {
        indirect case sharedLinkOtpWritableNone(Box.SharedLinkOtpWritableNone)
        indirect case sharedLinkOtpWritableOpen(Box.SharedLinkOtpWritableOpen)
        indirect case sharedLinkOtpWritableAllowlist(Box.SharedLinkOtpWritableAllowlist)
        case other(JSON)
    }
}

extension BoxContracts1.Files.Request.UpdateSharedLink {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharedLink: Hashable, Sendable, JSON.Coded {
        public var access: BoxContracts1.Files.Request.UpdateSharedLink.SharedLink.Access?
        public var password: String?
        public var vanityName: String?
        public var unsharedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var permissions: BoxContracts1.Files.Request.UpdateSharedLink.SharedLink.Permissions?
        public var oneTimePasscode: BoxContracts1.Files.Request.UpdateSharedLink.SharedLink.OneTimePasscode?

        public init(
            access: BoxContracts1.Files.Request.UpdateSharedLink.SharedLink.Access? = nil,
            password: String? = nil,
            vanityName: String? = nil,
            unsharedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            permissions: BoxContracts1.Files.Request.UpdateSharedLink.SharedLink.Permissions? = nil,
            oneTimePasscode: BoxContracts1.Files.Request.UpdateSharedLink.SharedLink.OneTimePasscode? = nil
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

extension BoxContracts1.Files.Request.GetHeaders {
    public static var names: [String] { ["if-none-match", "boxapi", "x-rep-hints"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(ifNoneMatch: values.ifNoneMatch, boxapi: values.boxapi, xRepHints: values.xRepHints)
    }

    public var values: Values { .init(ifNoneMatch: ifNoneMatch, boxapi: boxapi, xRepHints: xRepHints) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension BoxContracts1.Files.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("if-none-match")
        public var ifNoneMatch: String?
        public var boxapi: String?
        @Named("x-rep-hints")
        public var xRepHints: String?

        public init(ifNoneMatch: String? = nil, boxapi: String? = nil, xRepHints: String? = nil) {
            self.ifNoneMatch = ifNoneMatch
            self.boxapi = boxapi
            self.xRepHints = xRepHints
        }
    }
}

extension BoxContracts1.Files.Request.Restore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parent: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension BoxContracts1.Files.Request.UpdateHeaders {
    public static var names: [String] { ["if-match"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(ifMatch: values.ifMatch)
    }

    public var values: Values { .init(ifMatch: ifMatch) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension BoxContracts1.Files.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("if-match")
        public var ifMatch: String?

        public init(ifMatch: String? = nil) {
            self.ifMatch = ifMatch
        }
    }
}

extension BoxContracts1.Files.Request.Update.SharedLink.Access {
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

extension BoxContracts1.Files.Request.Update.SharedLink.OneTimePasscode {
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

extension BoxContracts1.Files.Request.Update.SharedLink {
    public enum Access: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case company
        case collaborators
        case other(String)
    }
}

extension BoxContracts1.Files.Request.Update.SharedLink {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Permissions: Hashable, Sendable, JSON.Coded {
        public var canDownload: Bool?

        public init(canDownload: Bool? = nil) {
            self.canDownload = canDownload
        }
    }
}

extension BoxContracts1.Files.Request.Update.SharedLink {
    public enum OneTimePasscode: Hashable, Sendable, JSON.Coded {
        indirect case sharedLinkOtpWritableNone(Box.SharedLinkOtpWritableNone)
        indirect case sharedLinkOtpWritableOpen(Box.SharedLinkOtpWritableOpen)
        indirect case sharedLinkOtpWritableAllowlist(Box.SharedLinkOtpWritableAllowlist)
        case other(JSON)
    }
}

extension BoxContracts1.Files.Request.Update.Permissions.CanDownload {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "open": .open
            case "company": .company
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .open: "open"
        case .company: "company"
        case .other(let value): value
        }
    }
}

extension BoxContracts1.Files.Request.Update.Permissions {
    public enum CanDownload: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case company
        case other(String)
    }
}

extension BoxContracts1.Files.Request.Update {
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

extension BoxContracts1.Files.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharedLink: Hashable, Sendable, JSON.Coded {
        public var access: BoxContracts1.Files.Request.Update.SharedLink.Access?
        public var password: String?
        public var vanityName: String?
        public var unsharedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var permissions: BoxContracts1.Files.Request.Update.SharedLink.Permissions?
        public var oneTimePasscode: BoxContracts1.Files.Request.Update.SharedLink.OneTimePasscode?

        public init(
            access: BoxContracts1.Files.Request.Update.SharedLink.Access? = nil,
            password: String? = nil,
            vanityName: String? = nil,
            unsharedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            permissions: BoxContracts1.Files.Request.Update.SharedLink.Permissions? = nil,
            oneTimePasscode: BoxContracts1.Files.Request.Update.SharedLink.OneTimePasscode? = nil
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

extension BoxContracts1.Files.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Lock: Hashable, Sendable, JSON.Coded {
        public var access: String?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var isDownloadPrevented: Bool?

        public init(access: String? = nil, expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, isDownloadPrevented: Bool? = nil) {
            self.access = access
            self.expiresAt = expiresAt
            self.isDownloadPrevented = isDownloadPrevented
        }
    }
}

extension BoxContracts1.Files.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Permissions: Hashable, Sendable, JSON.Coded {
        public var canDownload: BoxContracts1.Files.Request.Update.Permissions.CanDownload?

        public init(canDownload: BoxContracts1.Files.Request.Update.Permissions.CanDownload? = nil) {
            self.canDownload = canDownload
        }
    }
}

extension BoxContracts1.Files.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Collections: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: String?

        public init(id: String? = nil, type: String? = nil) {
            self.id = id
            self.type = type
        }
    }
}

extension BoxContracts1.Files.Request.DeleteHeaders {
    public static var names: [String] { ["if-match"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(ifMatch: values.ifMatch)
    }

    public var values: Values { .init(ifMatch: ifMatch) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension BoxContracts1.Files.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("if-match")
        public var ifMatch: String?

        public init(ifMatch: String? = nil) {
            self.ifMatch = ifMatch
        }
    }
}

extension BoxContracts1.Files.Request.Copy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parent: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

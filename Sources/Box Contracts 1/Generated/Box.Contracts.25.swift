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
    public struct Folders: Folders.Interface, Sendable {
        public protocol Interface {
            var appItemAssociations: BoxContracts1.Folders.AppItemAssociations { get }
            var items: BoxContracts1.Folders.Items { get }
            var collaborations: BoxContracts1.Folders.Collaborations { get }
            var trash: BoxContracts1.Folders.Trash { get }
            var metadata: BoxContracts1.Folders.Metadata { get }
            var watermark: BoxContracts1.Folders.Watermark { get }
            func getSharedLink(folderId: String) async throws(Box.Failure) -> Box.FolderFull
            func updateSharedLink(folderId: String, _ request: BoxContracts1.Folders.Request.UpdateSharedLink) async throws(Box.Failure) -> Box.FolderFull
            func get(folderId: String, _ query: BoxContracts1.Folders.Request.GetQuery, _ headers: BoxContracts1.Folders.Request.GetHeaders) async throws(Box.Failure) -> Box.FolderFull
            func restore(folderId: String, _ query: BoxContracts1.Folders.Request.RestoreQuery, _ request: BoxContracts1.Folders.Request.Restore) async throws(Box.Failure) -> Box.TrashFolderRestored
            func update(
                folderId: String,
                _ query: BoxContracts1.Folders.Request.UpdateQuery,
                _ headers: BoxContracts1.Folders.Request.UpdateHeaders,
                _ request: BoxContracts1.Folders.Request.Update
            ) async throws(Box.Failure) -> Box.FolderFull
            func delete(folderId: String, _ query: BoxContracts1.Folders.Request.DeleteQuery, _ headers: BoxContracts1.Folders.Request.DeleteHeaders) async throws(Box.Failure)
            func create(_ query: BoxContracts1.Folders.Request.CreateQuery, _ request: BoxContracts1.Folders.Request.Create) async throws(Box.Failure) -> Box.FolderFull
            func copy(folderId: String, _ query: BoxContracts1.Folders.Request.CopyQuery, _ request: BoxContracts1.Folders.Request.Copy) async throws(Box.Failure) -> Box.FolderFull
        }
    }
}

extension BoxContracts1.Folders: HTTP.Interface {}

extension BoxContracts1.Folders.GetSharedLink: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/folders"
        \.folderId
        HTTP.Query.Pair("fields", "shared_link")
    }
}

extension BoxContracts1.Folders.UpdateSharedLink: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2.0/folders"
        \.folderId
        HTTP.Query.Pair("fields", "shared_link")
        HTTP.Body.json(BoxContracts1.Folders.Request.UpdateSharedLink.self)
    }
}

extension BoxContracts1.Folders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/folders"
        \.folderId
        HTTP.Query.form(BoxContracts1.Folders.Request.GetQuery.self)
        HTTP.Header.record(BoxContracts1.Folders.Request.GetHeaders.self)
    }
}

extension BoxContracts1.Folders.Restore: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2.0/folders"
        \.folderId
        HTTP.Query.form(BoxContracts1.Folders.Request.RestoreQuery.self)
        HTTP.Body.json(BoxContracts1.Folders.Request.Restore.self)
    }
}

extension BoxContracts1.Folders.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2.0/folders"
        \.folderId
        HTTP.Query.form(BoxContracts1.Folders.Request.UpdateQuery.self)
        HTTP.Header.record(BoxContracts1.Folders.Request.UpdateHeaders.self)
        HTTP.Body.json(BoxContracts1.Folders.Request.Update.self)
    }
}

extension BoxContracts1.Folders.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2.0/folders"
        \.folderId
        HTTP.Query.form(BoxContracts1.Folders.Request.DeleteQuery.self)
        HTTP.Header.record(BoxContracts1.Folders.Request.DeleteHeaders.self)
    }
}

extension BoxContracts1.Folders.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2.0/folders"
        HTTP.Query.form(BoxContracts1.Folders.Request.CreateQuery.self)
        HTTP.Body.json(BoxContracts1.Folders.Request.Create.self)
    }
}

extension BoxContracts1.Folders.Copy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2.0/folders"
        \.folderId
        "copy"
        HTTP.Query.form(BoxContracts1.Folders.Request.CopyQuery.self)
        HTTP.Body.json(BoxContracts1.Folders.Request.Copy.self)
    }
}

extension BoxContracts1.Folders {
    public enum Request {}
}

extension BoxContracts1.Folders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateSharedLink: Hashable, Sendable, JSON.Coded {
        public var sharedLink: BoxContracts1.Folders.Request.UpdateSharedLink.SharedLink?

        public init(sharedLink: BoxContracts1.Folders.Request.UpdateSharedLink.SharedLink? = nil) {
            self.sharedLink = sharedLink
        }
    }
}

extension BoxContracts1.Folders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: Box.Joined<String>?
        public var sort: BoxContracts1.Folders.Request.GetQuery.Sort?
        public var direction: BoxContracts1.Folders.Request.GetQuery.Direction?
        public var offset: Int64?
        public var limit: Int64?

        public init(
            fields: Box.Joined<String>? = nil,
            sort: BoxContracts1.Folders.Request.GetQuery.Sort? = nil,
            direction: BoxContracts1.Folders.Request.GetQuery.Direction? = nil,
            offset: Int64? = nil,
            limit: Int64? = nil
        ) {
            self.fields = fields
            self.sort = sort
            self.direction = direction
            self.offset = offset
            self.limit = limit
        }
    }
}

extension BoxContracts1.Folders.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var ifNoneMatch: String?
        public var boxapi: String?

        public init(ifNoneMatch: String? = nil, boxapi: String? = nil) {
            self.ifNoneMatch = ifNoneMatch
            self.boxapi = boxapi
        }
    }
}

extension BoxContracts1.Folders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct RestoreQuery: Hashable, Sendable, Form.Coded {
        public var fields: Box.Joined<String>?

        public init(fields: Box.Joined<String>? = nil) {
            self.fields = fields
        }
    }
}

extension BoxContracts1.Folders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Restore: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var parent: BoxContracts1.Folders.Request.Restore.Parent?

        public init(name: String? = nil, parent: BoxContracts1.Folders.Request.Restore.Parent? = nil) {
            self.name = name
            self.parent = parent
        }
    }
}

extension BoxContracts1.Folders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var fields: Box.Joined<String>?

        public init(fields: Box.Joined<String>? = nil) {
            self.fields = fields
        }
    }
}

extension BoxContracts1.Folders.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var ifMatch: String?

        public init(ifMatch: String? = nil) {
            self.ifMatch = ifMatch
        }
    }
}

extension BoxContracts1.Folders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var description: String?
        public var syncState: BoxContracts1.Folders.Request.Update.SyncState?
        public var canNonOwnersInvite: Bool?
        public var parent: BoxContracts1.Folders.Request.Update.Parent?
        public var sharedLink: BoxContracts1.Folders.Request.Update.SharedLink?
        public var folderUploadEmail: BoxContracts1.Folders.Request.Update.FolderUploadEmail?
        public var tags: [String]?
        public var isCollaborationRestrictedToEnterprise: Bool?
        public var collections: [BoxContracts1.Folders.Request.Update.Collections]?
        public var canNonOwnersViewCollaborators: Bool?

        public init(
            name: String? = nil,
            description: String? = nil,
            syncState: BoxContracts1.Folders.Request.Update.SyncState? = nil,
            canNonOwnersInvite: Bool? = nil,
            parent: BoxContracts1.Folders.Request.Update.Parent? = nil,
            sharedLink: BoxContracts1.Folders.Request.Update.SharedLink? = nil,
            folderUploadEmail: BoxContracts1.Folders.Request.Update.FolderUploadEmail? = nil,
            tags: [String]? = nil,
            isCollaborationRestrictedToEnterprise: Bool? = nil,
            collections: [BoxContracts1.Folders.Request.Update.Collections]? = nil,
            canNonOwnersViewCollaborators: Bool? = nil
        ) {
            self.name = name
            self.description = description
            self.syncState = syncState
            self.canNonOwnersInvite = canNonOwnersInvite
            self.parent = parent
            self.sharedLink = sharedLink
            self.folderUploadEmail = folderUploadEmail
            self.tags = tags
            self.isCollaborationRestrictedToEnterprise = isCollaborationRestrictedToEnterprise
            self.collections = collections
            self.canNonOwnersViewCollaborators = canNonOwnersViewCollaborators
        }
    }
}

extension BoxContracts1.Folders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var recursive: Bool?

        public init(recursive: Bool? = nil) {
            self.recursive = recursive
        }
    }
}

extension BoxContracts1.Folders.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var ifMatch: String?

        public init(ifMatch: String? = nil) {
            self.ifMatch = ifMatch
        }
    }
}

extension BoxContracts1.Folders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: Box.Joined<String>?

        public init(fields: Box.Joined<String>? = nil) {
            self.fields = fields
        }
    }
}

extension BoxContracts1.Folders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var parent: BoxContracts1.Folders.Request.Create.Parent
        public var folderUploadEmail: BoxContracts1.Folders.Request.Create.FolderUploadEmail?
        public var syncState: BoxContracts1.Folders.Request.Create.SyncState?

        public init(
            name: String,
            parent: BoxContracts1.Folders.Request.Create.Parent,
            folderUploadEmail: BoxContracts1.Folders.Request.Create.FolderUploadEmail? = nil,
            syncState: BoxContracts1.Folders.Request.Create.SyncState? = nil
        ) {
            self.name = name
            self.parent = parent
            self.folderUploadEmail = folderUploadEmail
            self.syncState = syncState
        }
    }
}

extension BoxContracts1.Folders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CopyQuery: Hashable, Sendable, Form.Coded {
        public var fields: Box.Joined<String>?

        public init(fields: Box.Joined<String>? = nil) {
            self.fields = fields
        }
    }
}

extension BoxContracts1.Folders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Copy: Hashable, Sendable, JSON.Coded {
        public var parent: BoxContracts1.Folders.Request.Copy.Parent
        public var name: String?

        public init(parent: BoxContracts1.Folders.Request.Copy.Parent, name: String? = nil) {
            self.parent = parent
            self.name = name
        }
    }
}

extension BoxContracts1.Folders.Request.UpdateSharedLink.SharedLink.Access {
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

extension BoxContracts1.Folders.Request.UpdateSharedLink.SharedLink.OneTimePasscode {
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

extension BoxContracts1.Folders.Request.UpdateSharedLink.SharedLink {
    public enum Access: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case company
        case collaborators
        case other(String)
    }
}

extension BoxContracts1.Folders.Request.UpdateSharedLink.SharedLink {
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

extension BoxContracts1.Folders.Request.UpdateSharedLink.SharedLink {
    public enum OneTimePasscode: Hashable, Sendable, JSON.Coded {
        indirect case sharedLinkOtpWritableNone(Box.SharedLinkOtpWritableNone)
        indirect case sharedLinkOtpWritableOpen(Box.SharedLinkOtpWritableOpen)
        indirect case sharedLinkOtpWritableAllowlist(Box.SharedLinkOtpWritableAllowlist)
        case other(JSON)
    }
}

extension BoxContracts1.Folders.Request.UpdateSharedLink {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharedLink: Hashable, Sendable, JSON.Coded {
        public var access: BoxContracts1.Folders.Request.UpdateSharedLink.SharedLink.Access?
        public var password: String?
        public var vanityName: String?
        public var unsharedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var permissions: BoxContracts1.Folders.Request.UpdateSharedLink.SharedLink.Permissions?
        public var oneTimePasscode: BoxContracts1.Folders.Request.UpdateSharedLink.SharedLink.OneTimePasscode?

        public init(
            access: BoxContracts1.Folders.Request.UpdateSharedLink.SharedLink.Access? = nil,
            password: String? = nil,
            vanityName: String? = nil,
            unsharedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            permissions: BoxContracts1.Folders.Request.UpdateSharedLink.SharedLink.Permissions? = nil,
            oneTimePasscode: BoxContracts1.Folders.Request.UpdateSharedLink.SharedLink.OneTimePasscode? = nil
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

extension BoxContracts1.Folders.Request.GetQuery.Sort {
    public var description: String { rawValue }
}

extension BoxContracts1.Folders.Request.GetQuery.Direction {
    public var description: String { rawValue }
}

extension BoxContracts1.Folders.Request.GetQuery {
    public enum Sort: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case id
        case name
        case date
        case size
    }
}

extension BoxContracts1.Folders.Request.GetQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc = "ASC"
        case desc = "DESC"
    }
}

extension BoxContracts1.Folders.Request.GetHeaders {
    public static var names: [String] { ["if-none-match", "boxapi"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(ifNoneMatch: values.ifNoneMatch, boxapi: values.boxapi)
    }

    public var values: Values { .init(ifNoneMatch: ifNoneMatch, boxapi: boxapi) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension BoxContracts1.Folders.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("if-none-match")
        public var ifNoneMatch: String?
        public var boxapi: String?

        public init(ifNoneMatch: String? = nil, boxapi: String? = nil) {
            self.ifNoneMatch = ifNoneMatch
            self.boxapi = boxapi
        }
    }
}

extension BoxContracts1.Folders.Request.Restore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parent: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension BoxContracts1.Folders.Request.UpdateHeaders {
    public static var names: [String] { ["if-match"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(ifMatch: values.ifMatch)
    }

    public var values: Values { .init(ifMatch: ifMatch) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension BoxContracts1.Folders.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("if-match")
        public var ifMatch: String?

        public init(ifMatch: String? = nil) {
            self.ifMatch = ifMatch
        }
    }
}

extension BoxContracts1.Folders.Request.Update.SyncState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "synced": .synced
            case "not_synced": .notSynced
            case "partially_synced": .partiallySynced
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .synced: "synced"
        case .notSynced: "not_synced"
        case .partiallySynced: "partially_synced"
        case .other(let value): value
        }
    }
}

extension BoxContracts1.Folders.Request.Update.SharedLink.Access {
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

extension BoxContracts1.Folders.Request.Update.SharedLink.OneTimePasscode {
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

extension BoxContracts1.Folders.Request.Update.SharedLink {
    public enum Access: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case company
        case collaborators
        case other(String)
    }
}

extension BoxContracts1.Folders.Request.Update.SharedLink {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Permissions: Hashable, Sendable, JSON.Coded {
        public var canDownload: Bool?

        public init(canDownload: Bool? = nil) {
            self.canDownload = canDownload
        }
    }
}

extension BoxContracts1.Folders.Request.Update.SharedLink {
    public enum OneTimePasscode: Hashable, Sendable, JSON.Coded {
        indirect case sharedLinkOtpWritableNone(Box.SharedLinkOtpWritableNone)
        indirect case sharedLinkOtpWritableOpen(Box.SharedLinkOtpWritableOpen)
        indirect case sharedLinkOtpWritableAllowlist(Box.SharedLinkOtpWritableAllowlist)
        case other(JSON)
    }
}

extension BoxContracts1.Folders.Request.Update.FolderUploadEmail.Access {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "open": .open
            case "collaborators": .collaborators
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .open: "open"
        case .collaborators: "collaborators"
        case .other(let value): value
        }
    }
}

extension BoxContracts1.Folders.Request.Update.FolderUploadEmail {
    public enum Access: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case collaborators
        case other(String)
    }
}

extension BoxContracts1.Folders.Request.Update {
    public enum SyncState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case synced
        case notSynced
        case partiallySynced
        case other(String)
    }
}

extension BoxContracts1.Folders.Request.Update {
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

extension BoxContracts1.Folders.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharedLink: Hashable, Sendable, JSON.Coded {
        public var access: BoxContracts1.Folders.Request.Update.SharedLink.Access?
        public var password: String?
        public var vanityName: String?
        public var unsharedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var permissions: BoxContracts1.Folders.Request.Update.SharedLink.Permissions?
        public var oneTimePasscode: BoxContracts1.Folders.Request.Update.SharedLink.OneTimePasscode?

        public init(
            access: BoxContracts1.Folders.Request.Update.SharedLink.Access? = nil,
            password: String? = nil,
            vanityName: String? = nil,
            unsharedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            permissions: BoxContracts1.Folders.Request.Update.SharedLink.Permissions? = nil,
            oneTimePasscode: BoxContracts1.Folders.Request.Update.SharedLink.OneTimePasscode? = nil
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

extension BoxContracts1.Folders.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FolderUploadEmail: Hashable, Sendable, JSON.Coded {
        public var access: BoxContracts1.Folders.Request.Update.FolderUploadEmail.Access?

        public init(access: BoxContracts1.Folders.Request.Update.FolderUploadEmail.Access? = nil) {
            self.access = access
        }
    }
}

extension BoxContracts1.Folders.Request.Update {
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

extension BoxContracts1.Folders.Request.DeleteHeaders {
    public static var names: [String] { ["if-match"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(ifMatch: values.ifMatch)
    }

    public var values: Values { .init(ifMatch: ifMatch) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension BoxContracts1.Folders.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("if-match")
        public var ifMatch: String?

        public init(ifMatch: String? = nil) {
            self.ifMatch = ifMatch
        }
    }
}

extension BoxContracts1.Folders.Request.Create.FolderUploadEmail.Access {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "open": .open
            case "collaborators": .collaborators
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .open: "open"
        case .collaborators: "collaborators"
        case .other(let value): value
        }
    }
}

extension BoxContracts1.Folders.Request.Create.FolderUploadEmail {
    public enum Access: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case collaborators
        case other(String)
    }
}

extension BoxContracts1.Folders.Request.Create.SyncState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "synced": .synced
            case "not_synced": .notSynced
            case "partially_synced": .partiallySynced
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .synced: "synced"
        case .notSynced: "not_synced"
        case .partiallySynced: "partially_synced"
        case .other(let value): value
        }
    }
}

extension BoxContracts1.Folders.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parent: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension BoxContracts1.Folders.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FolderUploadEmail: Hashable, Sendable, JSON.Coded {
        public var access: BoxContracts1.Folders.Request.Create.FolderUploadEmail.Access?

        public init(access: BoxContracts1.Folders.Request.Create.FolderUploadEmail.Access? = nil) {
            self.access = access
        }
    }
}

extension BoxContracts1.Folders.Request.Create {
    public enum SyncState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case synced
        case notSynced
        case partiallySynced
        case other(String)
    }
}

extension BoxContracts1.Folders.Request.Copy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parent: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

public import Box_Types
public import Box_Types_1
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension BoxContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SharedItems: SharedItems.Interface, Sendable {
        public protocol Interface {
            func get(_ query: BoxContracts1.SharedItems.Request.GetQuery, _ headers: BoxContracts1.SharedItems.Request.GetHeaders) async throws(Box.Failure) -> BoxContracts1.SharedItems.Reply.Get
        }
    }
}

extension BoxContracts1.SharedItems: HTTP.Interface {}

extension BoxContracts1.SharedItems.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/shared_items"
        HTTP.Query.form(BoxContracts1.SharedItems.Request.GetQuery.self)
        HTTP.Header.record(BoxContracts1.SharedItems.Request.GetHeaders.self)
    }
}

extension BoxContracts1.SharedItems {
    public enum Request {}
}

extension BoxContracts1.SharedItems.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: Box.Joined<String>?

        public init(fields: Box.Joined<String>? = nil) {
            self.fields = fields
        }
    }
}

extension BoxContracts1.SharedItems.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var boxapi: String
        public var ifNoneMatch: String?

        public init(boxapi: String, ifNoneMatch: String? = nil) {
            self.boxapi = boxapi
            self.ifNoneMatch = ifNoneMatch
        }
    }
}

extension BoxContracts1.SharedItems {
    public enum Reply {}
}

extension BoxContracts1.SharedItems.Reply {
    public enum Get: Hashable, Sendable, JSON.Coded {
        indirect case fileFull(Box.FileFull)
        indirect case folderFull(Box.FolderFull)
        indirect case webLink(Box.WebLink)
        indirect case appItem(Box.AppItem)
        case other(JSON)
    }
}

extension BoxContracts1.SharedItems.Request.GetHeaders {
    public static var names: [String] { ["if-none-match", "boxapi"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(boxapi: values.boxapi, ifNoneMatch: values.ifNoneMatch)
    }

    public var values: Values { .init(boxapi: boxapi, ifNoneMatch: ifNoneMatch) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension BoxContracts1.SharedItems.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var boxapi: String
        @Named("if-none-match")
        public var ifNoneMatch: String?

        public init(boxapi: String, ifNoneMatch: String? = nil) {
            self.boxapi = boxapi
            self.ifNoneMatch = ifNoneMatch
        }
    }
}

extension BoxContracts1.SharedItems.Reply.Get {
    public static var coder: Box.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("app_item") { return .appItem(try Box.AppItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("file") { return .fileFull(try Box.FileFull.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("folder") { return .folderFull(try Box.FolderFull.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("web_link") { return .webLink(try Box.WebLink.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .fileFull(let value): try Box.FileFull.coder.json(value)
                case .folderFull(let value): try Box.FolderFull.coder.json(value)
                case .webLink(let value): try Box.WebLink.coder.json(value)
                case .appItem(let value): try Box.AppItem.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

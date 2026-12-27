public import Box_Types
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension BoxContracts1.Folders {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Items: Items.Interface, Sendable {
        public protocol Interface {
            func list(folderId: String, _ query: BoxContracts1.Folders.Items.Request.ListQuery, _ headers: BoxContracts1.Folders.Items.Request.ListHeaders) async throws(Box.Failure) -> Box.Items
        }
    }
}

extension BoxContracts1.Folders.Items: HTTP.Interface {}

extension BoxContracts1.Folders.Items.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("2.0/folders/trash/items")
        "2.0/folders"
        \.folderId
        "items"
        HTTP.Query.form(BoxContracts1.Folders.Items.Request.ListQuery.self)
        HTTP.Header.record(BoxContracts1.Folders.Items.Request.ListHeaders.self)
    }
}

extension BoxContracts1.Folders.Items {
    public enum Request {}
}

extension BoxContracts1.Folders.Items.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: Box.Joined<String>?
        public var usemarker: Bool?
        public var marker: String?
        public var offset: Int64?
        public var limit: Int64?
        public var sort: BoxContracts1.Folders.Items.Request.ListQuery.Sort?
        public var direction: BoxContracts1.Folders.Items.Request.ListQuery.Direction?

        public init(
            fields: Box.Joined<String>? = nil,
            usemarker: Bool? = nil,
            marker: String? = nil,
            offset: Int64? = nil,
            limit: Int64? = nil,
            sort: BoxContracts1.Folders.Items.Request.ListQuery.Sort? = nil,
            direction: BoxContracts1.Folders.Items.Request.ListQuery.Direction? = nil
        ) {
            self.fields = fields
            self.usemarker = usemarker
            self.marker = marker
            self.offset = offset
            self.limit = limit
            self.sort = sort
            self.direction = direction
        }
    }
}

extension BoxContracts1.Folders.Items.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var boxapi: String?

        public init(boxapi: String? = nil) {
            self.boxapi = boxapi
        }
    }
}

extension BoxContracts1.Folders.Items.Request.ListQuery.Sort {
    public var description: String { rawValue }
}

extension BoxContracts1.Folders.Items.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension BoxContracts1.Folders.Items.Request.ListQuery {
    public enum Sort: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case id
        case name
        case date
        case size
    }
}

extension BoxContracts1.Folders.Items.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc = "ASC"
        case desc = "DESC"
    }
}

extension BoxContracts1.Folders.Items.Request.ListHeaders {
    public static var names: [String] { ["boxapi"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(boxapi: values.boxapi)
    }

    public var values: Values { .init(boxapi: boxapi) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension BoxContracts1.Folders.Items.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var boxapi: String?

        public init(boxapi: String? = nil) {
            self.boxapi = boxapi
        }
    }
}

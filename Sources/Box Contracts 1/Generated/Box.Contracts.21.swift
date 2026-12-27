public import Box_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension BoxContracts1.Folders.Trash {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Items: Items.Interface, Sendable {
        public protocol Interface {
            func list(_ query: BoxContracts1.Folders.Trash.Items.Request.ListQuery) async throws(Box.Failure) -> Box.Items
        }
    }
}

extension BoxContracts1.Folders.Trash.Items: HTTP.Interface {}

extension BoxContracts1.Folders.Trash.Items.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/folders/trash/items"
        HTTP.Query.form(BoxContracts1.Folders.Trash.Items.Request.ListQuery.self)
    }
}

extension BoxContracts1.Folders.Trash.Items {
    public enum Request {}
}

extension BoxContracts1.Folders.Trash.Items.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: Box.Joined<String>?
        public var limit: Int64?
        public var offset: Int64?
        public var usemarker: Bool?
        public var marker: String?
        public var direction: BoxContracts1.Folders.Trash.Items.Request.ListQuery.Direction?
        public var sort: BoxContracts1.Folders.Trash.Items.Request.ListQuery.Sort?

        public init(
            fields: Box.Joined<String>? = nil,
            limit: Int64? = nil,
            offset: Int64? = nil,
            usemarker: Bool? = nil,
            marker: String? = nil,
            direction: BoxContracts1.Folders.Trash.Items.Request.ListQuery.Direction? = nil,
            sort: BoxContracts1.Folders.Trash.Items.Request.ListQuery.Sort? = nil
        ) {
            self.fields = fields
            self.limit = limit
            self.offset = offset
            self.usemarker = usemarker
            self.marker = marker
            self.direction = direction
            self.sort = sort
        }
    }
}

extension BoxContracts1.Folders.Trash.Items.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension BoxContracts1.Folders.Trash.Items.Request.ListQuery.Sort {
    public var description: String { rawValue }
}

extension BoxContracts1.Folders.Trash.Items.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc = "ASC"
        case desc = "DESC"
    }
}

extension BoxContracts1.Folders.Trash.Items.Request.ListQuery {
    public enum Sort: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case name
        case date
        case size
    }
}

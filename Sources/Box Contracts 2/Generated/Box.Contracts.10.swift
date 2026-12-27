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

extension BoxContracts2.Collections {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Items: Items.Interface, Sendable {
        public protocol Interface {
            func list(collectionId: String, _ query: BoxContracts2.Collections.Items.Request.ListQuery) async throws(Box.Failure) -> Box.ItemsOffsetPaginated
        }
    }
}

extension BoxContracts2.Collections.Items: HTTP.Interface {}

extension BoxContracts2.Collections.Items.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/collections"
        \.collectionId
        "items"
        HTTP.Query.form(BoxContracts2.Collections.Items.Request.ListQuery.self)
    }
}

extension BoxContracts2.Collections.Items {
    public enum Request {}
}

extension BoxContracts2.Collections.Items.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: Box.Joined<String>?
        public var offset: Int64?
        public var limit: Int64?

        public init(fields: Box.Joined<String>? = nil, offset: Int64? = nil, limit: Int64? = nil) {
            self.fields = fields
            self.offset = offset
            self.limit = limit
        }
    }
}

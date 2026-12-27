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
import JSON

extension BoxContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Collections: Collections.Interface, Sendable {
        public protocol Interface {
            var items: BoxContracts2.Collections.Items { get }
            func list(_ query: BoxContracts2.Collections.Request.ListQuery) async throws(Box.Failure) -> Box.Collections
            func get(collectionId: String) async throws(Box.Failure) -> Box.Collection
        }
    }
}

extension BoxContracts2.Collections: HTTP.Interface {}

extension BoxContracts2.Collections.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/collections"
        HTTP.Query.form(BoxContracts2.Collections.Request.ListQuery.self)
    }
}

extension BoxContracts2.Collections.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/collections"
        \.collectionId
    }
}

extension BoxContracts2.Collections {
    public enum Request {}
}

extension BoxContracts2.Collections.Request {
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

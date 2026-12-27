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

extension BoxContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RecentItems: RecentItems.Interface, Sendable {
        public protocol Interface {
            func get(_ query: BoxContracts2.RecentItems.Request.GetQuery) async throws(Box.Failure) -> Box.RecentItems
        }
    }
}

extension BoxContracts2.RecentItems: HTTP.Interface {}

extension BoxContracts2.RecentItems.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/recent_items"
        HTTP.Query.form(BoxContracts2.RecentItems.Request.GetQuery.self)
    }
}

extension BoxContracts2.RecentItems {
    public enum Request {}
}

extension BoxContracts2.RecentItems.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: Box.Joined<String>?
        public var limit: Int64?
        public var marker: String?

        public init(fields: Box.Joined<String>? = nil, limit: Int64? = nil, marker: String? = nil) {
            self.fields = fields
            self.limit = limit
            self.marker = marker
        }
    }
}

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

extension BoxContracts2.Groups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Memberships: Memberships.Interface, Sendable {
        public protocol Interface {
            func list(groupId: String, _ query: BoxContracts2.Groups.Memberships.Request.ListQuery) async throws(Box.Failure) -> Box.GroupMemberships
        }
    }
}

extension BoxContracts2.Groups.Memberships: HTTP.Interface {}

extension BoxContracts2.Groups.Memberships.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/groups"
        \.groupId
        "memberships"
        HTTP.Query.form(BoxContracts2.Groups.Memberships.Request.ListQuery.self)
    }
}

extension BoxContracts2.Groups.Memberships {
    public enum Request {}
}

extension BoxContracts2.Groups.Memberships.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var offset: Int64?

        public init(limit: Int64? = nil, offset: Int64? = nil) {
            self.limit = limit
            self.offset = offset
        }
    }
}

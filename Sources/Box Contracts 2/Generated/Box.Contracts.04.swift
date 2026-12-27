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

extension BoxContracts2.Groups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Collaborations: Collaborations.Interface, Sendable {
        public protocol Interface {
            func list(groupId: String, _ query: BoxContracts2.Groups.Collaborations.Request.ListQuery) async throws(Box.Failure) -> Box.CollaborationsOffsetPaginated
        }
    }
}

extension BoxContracts2.Groups.Collaborations: HTTP.Interface {}

extension BoxContracts2.Groups.Collaborations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/groups"
        \.groupId
        "collaborations"
        HTTP.Query.form(BoxContracts2.Groups.Collaborations.Request.ListQuery.self)
    }
}

extension BoxContracts2.Groups.Collaborations {
    public enum Request {}
}

extension BoxContracts2.Groups.Collaborations.Request {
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

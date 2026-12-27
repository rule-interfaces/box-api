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

extension BoxContracts2.RetentionPolicies {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Assignments: Assignments.Interface, Sendable {
        public protocol Interface {
            func get(retentionPolicyId: String, _ query: BoxContracts2.RetentionPolicies.Assignments.Request.GetQuery) async throws(Box.Failure) -> Box.RetentionPolicyAssignments
        }
    }
}

extension BoxContracts2.RetentionPolicies.Assignments: HTTP.Interface {}

extension BoxContracts2.RetentionPolicies.Assignments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/retention_policies"
        \.retentionPolicyId
        "assignments"
        HTTP.Query.form(BoxContracts2.RetentionPolicies.Assignments.Request.GetQuery.self)
    }
}

extension BoxContracts2.RetentionPolicies.Assignments {
    public enum Request {}
}

extension BoxContracts2.RetentionPolicies.Assignments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var type: BoxContracts2.RetentionPolicies.Assignments.Request.GetQuery.TypeValue?
        public var fields: Box.Joined<String>?
        public var marker: String?
        public var limit: Int64?

        public init(type: BoxContracts2.RetentionPolicies.Assignments.Request.GetQuery.TypeValue? = nil, fields: Box.Joined<String>? = nil, marker: String? = nil, limit: Int64? = nil) {
            self.type = type
            self.fields = fields
            self.marker = marker
            self.limit = limit
        }
    }
}

extension BoxContracts2.RetentionPolicies.Assignments.Request.GetQuery.TypeValue {
    public var description: String { rawValue }
}

extension BoxContracts2.RetentionPolicies.Assignments.Request.GetQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case folder
        case enterprise
        case metadataTemplate = "metadata_template"
    }
}

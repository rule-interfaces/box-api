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

extension BoxContracts2.LegalHoldPolicyAssignments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FileVersionsOnHold: FileVersionsOnHold.Interface, Sendable {
        public protocol Interface {
            func get(legalHoldPolicyAssignmentId: String, _ query: BoxContracts2.LegalHoldPolicyAssignments.FileVersionsOnHold.Request.GetQuery) async throws(Box.Failure) -> Box.FileVersionsOnHold
        }
    }
}

extension BoxContracts2.LegalHoldPolicyAssignments.FileVersionsOnHold: HTTP.Interface {}

extension BoxContracts2.LegalHoldPolicyAssignments.FileVersionsOnHold.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/legal_hold_policy_assignments"
        \.legalHoldPolicyAssignmentId
        "file_versions_on_hold"
        HTTP.Query.form(BoxContracts2.LegalHoldPolicyAssignments.FileVersionsOnHold.Request.GetQuery.self)
    }
}

extension BoxContracts2.LegalHoldPolicyAssignments.FileVersionsOnHold {
    public enum Request {}
}

extension BoxContracts2.LegalHoldPolicyAssignments.FileVersionsOnHold.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var marker: String?
        public var limit: Int64?
        public var fields: Box.Joined<String>?

        public init(marker: String? = nil, limit: Int64? = nil, fields: Box.Joined<String>? = nil) {
            self.marker = marker
            self.limit = limit
            self.fields = fields
        }
    }
}

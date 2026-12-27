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

extension BoxContracts2.RetentionPolicyAssignments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FileVersionsUnderRetention: FileVersionsUnderRetention.Interface, Sendable {
        public protocol Interface {
            func get(
                retentionPolicyAssignmentId: String,
                _ query: BoxContracts2.RetentionPolicyAssignments.FileVersionsUnderRetention.Request.GetQuery
            ) async throws(Box.Failure) -> Box.FilesUnderRetention
        }
    }
}

extension BoxContracts2.RetentionPolicyAssignments.FileVersionsUnderRetention: HTTP.Interface {}

extension BoxContracts2.RetentionPolicyAssignments.FileVersionsUnderRetention.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/retention_policy_assignments"
        \.retentionPolicyAssignmentId
        "file_versions_under_retention"
        HTTP.Query.form(BoxContracts2.RetentionPolicyAssignments.FileVersionsUnderRetention.Request.GetQuery.self)
    }
}

extension BoxContracts2.RetentionPolicyAssignments.FileVersionsUnderRetention {
    public enum Request {}
}

extension BoxContracts2.RetentionPolicyAssignments.FileVersionsUnderRetention.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var marker: String?
        public var limit: Int64?

        public init(marker: String? = nil, limit: Int64? = nil) {
            self.marker = marker
            self.limit = limit
        }
    }
}

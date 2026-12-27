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
public import JSON
public import JSON_Macros

extension BoxContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RetentionPolicyAssignments: RetentionPolicyAssignments.Interface, Sendable {
        public protocol Interface {
            var filesUnderRetention: BoxContracts2.RetentionPolicyAssignments.FilesUnderRetention { get }
            var fileVersionsUnderRetention: BoxContracts2.RetentionPolicyAssignments.FileVersionsUnderRetention { get }
            func create(_ request: BoxContracts2.RetentionPolicyAssignments.Request.Create) async throws(Box.Failure) -> Box.RetentionPolicyAssignment
            func get(retentionPolicyAssignmentId: String, _ query: BoxContracts2.RetentionPolicyAssignments.Request.GetQuery) async throws(Box.Failure) -> Box.RetentionPolicyAssignment
            func delete(retentionPolicyAssignmentId: String) async throws(Box.Failure)
        }
    }
}

extension BoxContracts2.RetentionPolicyAssignments: HTTP.Interface {}

extension BoxContracts2.RetentionPolicyAssignments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2.0/retention_policy_assignments"
        HTTP.Body.json(BoxContracts2.RetentionPolicyAssignments.Request.Create.self)
    }
}

extension BoxContracts2.RetentionPolicyAssignments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/retention_policy_assignments"
        \.retentionPolicyAssignmentId
        HTTP.Query.form(BoxContracts2.RetentionPolicyAssignments.Request.GetQuery.self)
    }
}

extension BoxContracts2.RetentionPolicyAssignments.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2.0/retention_policy_assignments"
        \.retentionPolicyAssignmentId
    }
}

extension BoxContracts2.RetentionPolicyAssignments {
    public enum Request {}
}

extension BoxContracts2.RetentionPolicyAssignments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var policyId: String
        public var assignTo: BoxContracts2.RetentionPolicyAssignments.Request.Create.AssignTo
        public var filterFields: [BoxContracts2.RetentionPolicyAssignments.Request.Create.FilterFields]?
        public var startDateField: String?

        public init(
            policyId: String,
            assignTo: BoxContracts2.RetentionPolicyAssignments.Request.Create.AssignTo,
            filterFields: [BoxContracts2.RetentionPolicyAssignments.Request.Create.FilterFields]? = nil,
            startDateField: String? = nil
        ) {
            self.policyId = policyId
            self.assignTo = assignTo
            self.filterFields = filterFields
            self.startDateField = startDateField
        }
    }
}

extension BoxContracts2.RetentionPolicyAssignments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: Box.Joined<String>?

        public init(fields: Box.Joined<String>? = nil) {
            self.fields = fields
        }
    }
}

extension BoxContracts2.RetentionPolicyAssignments.Request.Create.AssignTo.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enterprise": .enterprise
            case "folder": .folder
            case "metadata_template": .metadataTemplate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enterprise: "enterprise"
        case .folder: "folder"
        case .metadataTemplate: "metadata_template"
        case .other(let value): value
        }
    }
}

extension BoxContracts2.RetentionPolicyAssignments.Request.Create.AssignTo {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enterprise
        case folder
        case metadataTemplate
        case other(String)
    }
}

extension BoxContracts2.RetentionPolicyAssignments.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssignTo: Hashable, Sendable, JSON.Coded {
        public var type: BoxContracts2.RetentionPolicyAssignments.Request.Create.AssignTo.TypeValue
        public var id: String?

        public init(type: BoxContracts2.RetentionPolicyAssignments.Request.Create.AssignTo.TypeValue, id: String? = nil) {
            self.type = type
            self.id = id
        }
    }
}

extension BoxContracts2.RetentionPolicyAssignments.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilterFields: Hashable, Sendable, JSON.Coded {
        public var field: String?
        public var value: String?

        public init(field: String? = nil, value: String? = nil) {
            self.field = field
            self.value = value
        }
    }
}

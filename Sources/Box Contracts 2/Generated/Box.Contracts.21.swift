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
    public struct LegalHoldPolicyAssignments: LegalHoldPolicyAssignments.Interface, Sendable {
        public protocol Interface {
            var filesOnHold: BoxContracts2.LegalHoldPolicyAssignments.FilesOnHold { get }
            var fileVersionsOnHold: BoxContracts2.LegalHoldPolicyAssignments.FileVersionsOnHold { get }
            func get(_ query: BoxContracts2.LegalHoldPolicyAssignments.Request.GetQuery) async throws(Box.Failure) -> Box.LegalHoldPolicyAssignments
            func create(_ request: BoxContracts2.LegalHoldPolicyAssignments.Request.Create) async throws(Box.Failure) -> Box.LegalHoldPolicyAssignment
            func get(legalHoldPolicyAssignmentId: String) async throws(Box.Failure) -> Box.LegalHoldPolicyAssignment
            func delete(legalHoldPolicyAssignmentId: String) async throws(Box.Failure)
        }
    }
}

extension BoxContracts2.LegalHoldPolicyAssignments: HTTP.Interface {}

extension BoxContracts2.LegalHoldPolicyAssignments.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/legal_hold_policy_assignments"
        HTTP.Query.form(BoxContracts2.LegalHoldPolicyAssignments.Request.GetQuery.self)
    }
}

extension BoxContracts2.LegalHoldPolicyAssignments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2.0/legal_hold_policy_assignments"
        HTTP.Body.json(BoxContracts2.LegalHoldPolicyAssignments.Request.Create.self)
    }
}

extension BoxContracts2.LegalHoldPolicyAssignments.GetLegalHoldPolicyAssignmentId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/legal_hold_policy_assignments"
        \.legalHoldPolicyAssignmentId
    }
}

extension BoxContracts2.LegalHoldPolicyAssignments.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2.0/legal_hold_policy_assignments"
        \.legalHoldPolicyAssignmentId
    }
}

extension BoxContracts2.LegalHoldPolicyAssignments {
    public enum Request {}
}

extension BoxContracts2.LegalHoldPolicyAssignments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var policyId: String
        public var assignToType: BoxContracts2.LegalHoldPolicyAssignments.Request.GetQuery.AssignToType?
        public var assignToId: String?
        public var marker: String?
        public var limit: Int64?
        public var fields: Box.Joined<String>?

        public init(
            policyId: String,
            assignToType: BoxContracts2.LegalHoldPolicyAssignments.Request.GetQuery.AssignToType? = nil,
            assignToId: String? = nil,
            marker: String? = nil,
            limit: Int64? = nil,
            fields: Box.Joined<String>? = nil
        ) {
            self.policyId = policyId
            self.assignToType = assignToType
            self.assignToId = assignToId
            self.marker = marker
            self.limit = limit
            self.fields = fields
        }
    }
}

extension BoxContracts2.LegalHoldPolicyAssignments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var policyId: String
        public var assignTo: BoxContracts2.LegalHoldPolicyAssignments.Request.Create.AssignTo
        public var filterFields: [Box.LegalHoldPolicyAssignmentFilterField]?

        public init(policyId: String, assignTo: BoxContracts2.LegalHoldPolicyAssignments.Request.Create.AssignTo, filterFields: [Box.LegalHoldPolicyAssignmentFilterField]? = nil) {
            self.policyId = policyId
            self.assignTo = assignTo
            self.filterFields = filterFields
        }
    }
}

extension BoxContracts2.LegalHoldPolicyAssignments.Request.GetQuery.AssignToType {
    public var description: String { rawValue }
}

extension BoxContracts2.LegalHoldPolicyAssignments.Request.GetQuery {
    public enum AssignToType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case file
        case fileVersion = "file_version"
        case folder
        case user
        case ownership
        case interactions
        case metadataTemplate = "metadata_template"
    }
}

extension BoxContracts2.LegalHoldPolicyAssignments.Request.Create.AssignTo.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "file": .file
            case "file_version": .fileVersion
            case "folder": .folder
            case "user": .user
            case "ownership": .ownership
            case "interactions": .interactions
            case "metadata_template": .metadataTemplate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .file: "file"
        case .fileVersion: "file_version"
        case .folder: "folder"
        case .user: "user"
        case .ownership: "ownership"
        case .interactions: "interactions"
        case .metadataTemplate: "metadata_template"
        case .other(let value): value
        }
    }
}

extension BoxContracts2.LegalHoldPolicyAssignments.Request.Create.AssignTo {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case file
        case fileVersion
        case folder
        case user
        case ownership
        case interactions
        case metadataTemplate
        case other(String)
    }
}

extension BoxContracts2.LegalHoldPolicyAssignments.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssignTo: Hashable, Sendable, JSON.Coded {
        public var type: BoxContracts2.LegalHoldPolicyAssignments.Request.Create.AssignTo.TypeValue
        public var id: String

        public init(type: BoxContracts2.LegalHoldPolicyAssignments.Request.Create.AssignTo.TypeValue, id: String) {
            self.type = type
            self.id = id
        }
    }
}

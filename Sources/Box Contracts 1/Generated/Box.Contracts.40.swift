public import Box_Types
public import Box_Types_1
import Coder_Macros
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

extension BoxContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MetadataCascadePolicies: MetadataCascadePolicies.Interface, Sendable {
        public protocol Interface {
            func get(_ query: BoxContracts1.MetadataCascadePolicies.Request.GetQuery) async throws(Box.Failure) -> Box.MetadataCascadePolicies
            func create(_ request: BoxContracts1.MetadataCascadePolicies.Request.Create) async throws(Box.Failure) -> Box.MetadataCascadePolicy
            func get(metadataCascadePolicyId: String) async throws(Box.Failure) -> Box.MetadataCascadePolicy
            func delete(metadataCascadePolicyId: String) async throws(Box.Failure)
            func apply(metadataCascadePolicyId: String, _ request: BoxContracts1.MetadataCascadePolicies.Request.Apply) async throws(Box.Failure)
        }
    }
}

extension BoxContracts1.MetadataCascadePolicies: HTTP.Interface {}

extension BoxContracts1.MetadataCascadePolicies.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/metadata_cascade_policies"
        HTTP.Query.form(BoxContracts1.MetadataCascadePolicies.Request.GetQuery.self)
    }
}

extension BoxContracts1.MetadataCascadePolicies.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2.0/metadata_cascade_policies"
        HTTP.Body.json(BoxContracts1.MetadataCascadePolicies.Request.Create.self)
    }
}

extension BoxContracts1.MetadataCascadePolicies.GetMetadataCascadePolicyId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/metadata_cascade_policies"
        \.metadataCascadePolicyId
    }
}

extension BoxContracts1.MetadataCascadePolicies.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2.0/metadata_cascade_policies"
        \.metadataCascadePolicyId
    }
}

extension BoxContracts1.MetadataCascadePolicies.Apply: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2.0/metadata_cascade_policies"
        \.metadataCascadePolicyId
        "apply"
        HTTP.Body.json(BoxContracts1.MetadataCascadePolicies.Request.Apply.self)
    }
}

extension BoxContracts1.MetadataCascadePolicies {
    public enum Request {}
}

extension BoxContracts1.MetadataCascadePolicies.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var folderId: String
        public var ownerEnterpriseId: String?
        public var marker: String?
        public var offset: Int64?

        public init(folderId: String, ownerEnterpriseId: String? = nil, marker: String? = nil, offset: Int64? = nil) {
            self.folderId = folderId
            self.ownerEnterpriseId = ownerEnterpriseId
            self.marker = marker
            self.offset = offset
        }
    }
}

extension BoxContracts1.MetadataCascadePolicies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var folderId: String
        public var scope: BoxContracts1.MetadataCascadePolicies.Request.Create.Scope
        @Named("templateKey")
        public var templateKey: String

        public init(folderId: String, scope: BoxContracts1.MetadataCascadePolicies.Request.Create.Scope, templateKey: String) {
            self.folderId = folderId
            self.scope = scope
            self.templateKey = templateKey
        }
    }
}

extension BoxContracts1.MetadataCascadePolicies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Apply: Hashable, Sendable, JSON.Coded {
        public var conflictResolution: BoxContracts1.MetadataCascadePolicies.Request.Apply.ConflictResolution

        public init(conflictResolution: BoxContracts1.MetadataCascadePolicies.Request.Apply.ConflictResolution) {
            self.conflictResolution = conflictResolution
        }
    }
}

extension BoxContracts1.MetadataCascadePolicies.Request.Create.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "global": .global
            case "enterprise": .enterprise
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .global: "global"
        case .enterprise: "enterprise"
        case .other(let value): value
        }
    }
}

extension BoxContracts1.MetadataCascadePolicies.Request.Create {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case global
        case enterprise
        case other(String)
    }
}

extension BoxContracts1.MetadataCascadePolicies.Request.Apply.ConflictResolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "overwrite": .overwrite
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .overwrite: "overwrite"
        case .other(let value): value
        }
    }
}

extension BoxContracts1.MetadataCascadePolicies.Request.Apply {
    public enum ConflictResolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case overwrite
        case other(String)
    }
}

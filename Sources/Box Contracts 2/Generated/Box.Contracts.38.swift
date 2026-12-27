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
    public struct StoragePolicyAssignments: StoragePolicyAssignments.Interface, Sendable {
        public protocol Interface {
            func get(_ query: BoxContracts2.StoragePolicyAssignments.Request.GetQuery) async throws(Box.Failure) -> Box.StoragePolicyAssignments
            func create(_ request: BoxContracts2.StoragePolicyAssignments.Request.Create) async throws(Box.Failure) -> Box.StoragePolicyAssignment
            func get(storagePolicyAssignmentId: String) async throws(Box.Failure) -> Box.StoragePolicyAssignment
            func update(storagePolicyAssignmentId: String, _ request: BoxContracts2.StoragePolicyAssignments.Request.Update) async throws(Box.Failure) -> Box.StoragePolicyAssignment
            func delete(storagePolicyAssignmentId: String) async throws(Box.Failure)
        }
    }
}

extension BoxContracts2.StoragePolicyAssignments: HTTP.Interface {}

extension BoxContracts2.StoragePolicyAssignments.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/storage_policy_assignments"
        HTTP.Query.form(BoxContracts2.StoragePolicyAssignments.Request.GetQuery.self)
    }
}

extension BoxContracts2.StoragePolicyAssignments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2.0/storage_policy_assignments"
        HTTP.Body.json(BoxContracts2.StoragePolicyAssignments.Request.Create.self)
    }
}

extension BoxContracts2.StoragePolicyAssignments.GetStoragePolicyAssignmentId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/storage_policy_assignments"
        \.storagePolicyAssignmentId
    }
}

extension BoxContracts2.StoragePolicyAssignments.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2.0/storage_policy_assignments"
        \.storagePolicyAssignmentId
        HTTP.Body.json(BoxContracts2.StoragePolicyAssignments.Request.Update.self)
    }
}

extension BoxContracts2.StoragePolicyAssignments.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2.0/storage_policy_assignments"
        \.storagePolicyAssignmentId
    }
}

extension BoxContracts2.StoragePolicyAssignments {
    public enum Request {}
}

extension BoxContracts2.StoragePolicyAssignments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var resolvedForType: BoxContracts2.StoragePolicyAssignments.Request.GetQuery.ResolvedForType
        public var resolvedForId: String
        public var marker: String?

        public init(resolvedForType: BoxContracts2.StoragePolicyAssignments.Request.GetQuery.ResolvedForType, resolvedForId: String, marker: String? = nil) {
            self.resolvedForType = resolvedForType
            self.resolvedForId = resolvedForId
            self.marker = marker
        }
    }
}

extension BoxContracts2.StoragePolicyAssignments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var storagePolicy: BoxContracts2.StoragePolicyAssignments.Request.Create.StoragePolicy
        public var assignedTo: BoxContracts2.StoragePolicyAssignments.Request.Create.AssignedTo

        public init(storagePolicy: BoxContracts2.StoragePolicyAssignments.Request.Create.StoragePolicy, assignedTo: BoxContracts2.StoragePolicyAssignments.Request.Create.AssignedTo) {
            self.storagePolicy = storagePolicy
            self.assignedTo = assignedTo
        }
    }
}

extension BoxContracts2.StoragePolicyAssignments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var storagePolicy: BoxContracts2.StoragePolicyAssignments.Request.Update.StoragePolicy

        public init(storagePolicy: BoxContracts2.StoragePolicyAssignments.Request.Update.StoragePolicy) {
            self.storagePolicy = storagePolicy
        }
    }
}

extension BoxContracts2.StoragePolicyAssignments.Request.GetQuery.ResolvedForType {
    public var description: String { rawValue }
}

extension BoxContracts2.StoragePolicyAssignments.Request.GetQuery {
    public enum ResolvedForType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case user
        case enterprise
    }
}

extension BoxContracts2.StoragePolicyAssignments.Request.Create.StoragePolicy.TypeValue {
    public var description: String { rawValue }
}

extension BoxContracts2.StoragePolicyAssignments.Request.Create.StoragePolicy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case storagePolicy = "storage_policy"
    }
}

extension BoxContracts2.StoragePolicyAssignments.Request.Create.AssignedTo.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "user": .user
            case "enterprise": .enterprise
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .user: "user"
        case .enterprise: "enterprise"
        case .other(let value): value
        }
    }
}

extension BoxContracts2.StoragePolicyAssignments.Request.Create.AssignedTo {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case enterprise
        case other(String)
    }
}

extension BoxContracts2.StoragePolicyAssignments.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoragePolicy: Hashable, Sendable, JSON.Coded {
        public let type: BoxContracts2.StoragePolicyAssignments.Request.Create.StoragePolicy.TypeValue
        public var id: String

        public init(id: String) {
            self.id = id
            self.type = .storagePolicy
        }

        private init(type: BoxContracts2.StoragePolicyAssignments.Request.Create.StoragePolicy.TypeValue, id: String) {
            self.type = type
            self.id = id
        }
    }
}

extension BoxContracts2.StoragePolicyAssignments.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssignedTo: Hashable, Sendable, JSON.Coded {
        public var type: BoxContracts2.StoragePolicyAssignments.Request.Create.AssignedTo.TypeValue
        public var id: String

        public init(type: BoxContracts2.StoragePolicyAssignments.Request.Create.AssignedTo.TypeValue, id: String) {
            self.type = type
            self.id = id
        }
    }
}

extension BoxContracts2.StoragePolicyAssignments.Request.Update.StoragePolicy.TypeValue {
    public var description: String { rawValue }
}

extension BoxContracts2.StoragePolicyAssignments.Request.Update.StoragePolicy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case storagePolicy = "storage_policy"
    }
}

extension BoxContracts2.StoragePolicyAssignments.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoragePolicy: Hashable, Sendable, JSON.Coded {
        public let type: BoxContracts2.StoragePolicyAssignments.Request.Update.StoragePolicy.TypeValue
        public var id: String

        public init(id: String) {
            self.id = id
            self.type = .storagePolicy
        }

        private init(type: BoxContracts2.StoragePolicyAssignments.Request.Update.StoragePolicy.TypeValue, id: String) {
            self.type = type
            self.id = id
        }
    }
}

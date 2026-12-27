public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoragePolicyAssignment: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.StoragePolicyAssignment.TypeValue
        public var storagePolicy: Box.StoragePolicyAssignment.StoragePolicy?
        public var assignedTo: Box.StoragePolicyAssignment.AssignedTo?

        public init(id: String, storagePolicy: Box.StoragePolicyAssignment.StoragePolicy? = nil, assignedTo: Box.StoragePolicyAssignment.AssignedTo? = nil) {
            self.id = id
            self.storagePolicy = storagePolicy
            self.assignedTo = assignedTo
            self.type = .storagePolicyAssignment
        }

        private init(id: String, type: Box.StoragePolicyAssignment.TypeValue, storagePolicy: Box.StoragePolicyAssignment.StoragePolicy?, assignedTo: Box.StoragePolicyAssignment.AssignedTo?) {
            self.id = id
            self.type = type
            self.storagePolicy = storagePolicy
            self.assignedTo = assignedTo
        }
    }
}

extension Box.StoragePolicyAssignment.TypeValue {
    public var description: String { rawValue }
}

extension Box.StoragePolicyAssignment.StoragePolicy.TypeValue {
    public var description: String { rawValue }
}

extension Box.StoragePolicyAssignment.StoragePolicy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case storagePolicy = "storage_policy"
    }
}

extension Box.StoragePolicyAssignment {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case storagePolicyAssignment = "storage_policy_assignment"
    }
}

extension Box.StoragePolicyAssignment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoragePolicy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.StoragePolicyAssignment.StoragePolicy.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .storagePolicy
        }

        private init(id: String, type: Box.StoragePolicyAssignment.StoragePolicy.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Box.StoragePolicyAssignment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssignedTo: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: String?

        public init(id: String? = nil, type: String? = nil) {
            self.id = id
            self.type = type
        }
    }
}

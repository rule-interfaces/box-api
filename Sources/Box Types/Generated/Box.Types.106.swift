public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoragePolicy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.StoragePolicy.TypeValue
        public var name: String?

        public init(id: String, name: String? = nil) {
            self.id = id
            self.name = name
            self.type = .storagePolicy
        }

        private init(id: String, type: Box.StoragePolicy.TypeValue, name: String?) {
            self.id = id
            self.type = type
            self.name = name
        }
    }
}

extension Box.StoragePolicy.TypeValue {
    public var description: String { rawValue }
}

extension Box.StoragePolicy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case storagePolicy = "storage_policy"
    }
}

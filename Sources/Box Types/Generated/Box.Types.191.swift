public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoragePolicyMini: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.StoragePolicyMini.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .storagePolicy
        }

        private init(id: String, type: Box.StoragePolicyMini.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Box.StoragePolicyMini.TypeValue {
    public var description: String { rawValue }
}

extension Box.StoragePolicyMini {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case storagePolicy = "storage_policy"
    }
}

public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiTaxonomyReference: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var taxonomyKey: String?
        public var namespace: String?

        public init(type: String? = nil, taxonomyKey: String? = nil, namespace: String? = nil) {
            self.type = type
            self.taxonomyKey = taxonomyKey
            self.namespace = namespace
        }
    }
}

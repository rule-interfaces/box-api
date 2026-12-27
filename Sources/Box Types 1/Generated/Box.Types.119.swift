public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiTaxonomyFileReference: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var taxonomyKey: String?
        public var id: String?

        public init(type: String? = nil, taxonomyKey: String? = nil, id: String? = nil) {
            self.type = type
            self.taxonomyKey = taxonomyKey
            self.id = id
        }
    }
}

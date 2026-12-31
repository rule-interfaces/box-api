public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Collection: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: String?
        public var name: String?
        public var collectionType: String?

        public init(id: String? = nil, type: String? = nil, name: String? = nil, collectionType: String? = nil) {
            self.id = id
            self.type = type
            self.name = name
            self.collectionType = collectionType
        }
    }
}

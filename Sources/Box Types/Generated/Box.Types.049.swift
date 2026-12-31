public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailAliases: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64?
        public var entries: [Box.EmailAlias]?

        public init(totalCount: Int64? = nil, entries: [Box.EmailAlias]? = nil) {
            self.totalCount = totalCount
            self.entries = entries
        }
    }
}

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailAlias: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: String?
        public var email: String?
        public var isConfirmed: Bool?

        public init(id: String? = nil, type: String? = nil, email: String? = nil, isConfirmed: Bool? = nil) {
            self.id = id
            self.type = type
            self.email = email
            self.isConfirmed = isConfirmed
        }
    }
}

public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DevicePinner: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: String?
        public var ownedBy: Box.UserMini?
        public var productName: String?

        public init(id: String? = nil, type: String? = nil, ownedBy: Box.UserMini? = nil, productName: String? = nil) {
            self.id = id
            self.type = type
            self.ownedBy = ownedBy
            self.productName = productName
        }
    }
}

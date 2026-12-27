public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserBase: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.UserBase.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .user
        }

        private init(id: String, type: Box.UserBase.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Box.UserBase.TypeValue {
    public var description: String { rawValue }
}

extension Box.UserBase {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

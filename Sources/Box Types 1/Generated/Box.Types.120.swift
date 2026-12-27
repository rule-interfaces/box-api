public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GroupBase: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.GroupBase.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .group
        }

        private init(id: String, type: Box.GroupBase.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Box.GroupBase.TypeValue {
    public var description: String { rawValue }
}

extension Box.GroupBase {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case group
    }
}

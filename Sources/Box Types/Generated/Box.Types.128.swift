public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FolderReference: Hashable, Sendable, JSON.Coded {
        public let type: Box.FolderReference.TypeValue
        public var id: String

        public init(id: String) {
            self.id = id
            self.type = .folder
        }

        private init(type: Box.FolderReference.TypeValue, id: String) {
            self.type = type
            self.id = id
        }
    }
}

extension Box.FolderReference.TypeValue {
    public var description: String { rawValue }
}

extension Box.FolderReference {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case folder
    }
}

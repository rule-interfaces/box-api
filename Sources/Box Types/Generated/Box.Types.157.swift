public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileVersionMini: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.FileVersionMini.TypeValue
        public var sha1: String?

        public init(id: String, sha1: String? = nil) {
            self.id = id
            self.sha1 = sha1
            self.type = .fileVersion
        }

        private init(id: String, type: Box.FileVersionMini.TypeValue, sha1: String?) {
            self.id = id
            self.type = type
            self.sha1 = sha1
        }
    }
}

extension Box.FileVersionMini.TypeValue {
    public var description: String { rawValue }
}

extension Box.FileVersionMini {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileVersion = "file_version"
    }
}

public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FolderBase: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.FolderBase.TypeValue
        public var etag: String?

        public init(id: String, etag: String? = nil) {
            self.id = id
            self.etag = etag
            self.type = .folder
        }

        private init(id: String, type: Box.FolderBase.TypeValue, etag: String?) {
            self.id = id
            self.type = type
            self.etag = etag
        }
    }
}

extension Box.FolderBase.TypeValue {
    public var description: String { rawValue }
}

extension Box.FolderBase {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case folder
    }
}

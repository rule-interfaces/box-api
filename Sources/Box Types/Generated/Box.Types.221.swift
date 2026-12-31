public import JSON

extension Box {
    public enum Resource: Hashable, Sendable, JSON.Coded {
        indirect case folderMini(Box.FolderMini)
        indirect case fileMini(Box.FileMini)
        case other(JSON)
    }
}

extension Box.Resource {
    public static var coder: Box.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("folder") { return .folderMini(try Box.FolderMini.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("file") { return .fileMini(try Box.FileMini.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .folderMini(let value): try Box.FolderMini.coder.json(value)
                case .fileMini(let value): try Box.FileMini.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

public import Box_Types_1
public import JSON

extension Box {
    public enum Item: Hashable, Sendable, JSON.Coded {
        indirect case fileFull(Box.FileFull)
        indirect case folderMini(Box.FolderMini)
        indirect case webLink(Box.WebLink)
        case other(JSON)
    }
}

extension Box.Item {
    public static var coder: Box.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("file") { return .fileFull(try Box.FileFull.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("folder") { return .folderMini(try Box.FolderMini.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("web_link") { return .webLink(try Box.WebLink.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .fileFull(let value): try Box.FileFull.coder.json(value)
                case .folderMini(let value): try Box.FolderMini.coder.json(value)
                case .webLink(let value): try Box.WebLink.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

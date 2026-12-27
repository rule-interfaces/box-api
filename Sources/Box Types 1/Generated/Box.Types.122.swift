public import JSON

extension Box {
    public enum AppItemAssociatedItem: Hashable, Sendable, JSON.Coded {
        indirect case fileBase(Box.FileBase)
        indirect case folderBase(Box.FolderBase)
        indirect case webLinkBase(Box.WebLinkBase)
        case other(JSON)
    }
}

extension Box.AppItemAssociatedItem {
    public static var coder: Box.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("file") { return .fileBase(try Box.FileBase.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("folder") { return .folderBase(try Box.FolderBase.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("web_link") { return .webLinkBase(try Box.WebLinkBase.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .fileBase(let value): try Box.FileBase.coder.json(value)
                case .folderBase(let value): try Box.FolderBase.coder.json(value)
                case .webLinkBase(let value): try Box.WebLinkBase.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

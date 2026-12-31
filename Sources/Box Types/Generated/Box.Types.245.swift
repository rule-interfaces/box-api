public import JSON

extension Box {
    public enum SearchResultWithSharedLinkItem: Hashable, Sendable, JSON.Coded {
        indirect case fileFull(Box.FileFull)
        indirect case folderFull(Box.FolderFull)
        indirect case webLink(Box.WebLink)
        case other(JSON)
    }
}

extension Box.SearchResultWithSharedLinkItem {
    public static var coder: Box.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("file") { return .fileFull(try Box.FileFull.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("folder") { return .folderFull(try Box.FolderFull.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("web_link") { return .webLink(try Box.WebLink.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .fileFull(let value): try Box.FileFull.coder.json(value)
                case .folderFull(let value): try Box.FolderFull.coder.json(value)
                case .webLink(let value): try Box.WebLink.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

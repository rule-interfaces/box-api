public import JSON

extension Box {
    public enum EventSourceResource: Hashable, Sendable, JSON.Coded {
        indirect case user(Box.User)
        indirect case eventSource(Box.EventSource)
        indirect case file(Box.File)
        indirect case folder(Box.Folder)
        indirect case genericSource([String: JSON])
        indirect case appItemEventSource(Box.AppItemEventSource)
        case other(JSON)
    }
}

extension Box.EventSourceResource {
    public static var coder: Box.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("app_item") { return .appItemEventSource(try Box.AppItemEventSource.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("user") { return .user(try Box.User.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("file") { return .file(try Box.File.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("folder") { return .folder(try Box.Folder.coder.parse(json: json)) }
                if json.isObject && Box.has(json, ["item_type", "item_id", "item_name"]) { return .eventSource(try Box.EventSource.coder.parse(json: json)) }
                if json.isObject { return .genericSource(try JSON.Dictionary(JSON.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .user(let value): try Box.User.coder.json(value)
                case .eventSource(let value): try Box.EventSource.coder.json(value)
                case .file(let value): try Box.File.coder.json(value)
                case .folder(let value): try Box.Folder.coder.json(value)
                case .genericSource(let value): try JSON.Dictionary(JSON.coder).json(value)
                case .appItemEventSource(let value): try Box.AppItemEventSource.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

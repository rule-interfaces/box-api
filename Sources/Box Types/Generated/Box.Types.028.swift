public import Box_Types_1
public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Events: Hashable, Sendable, JSON.Coded {
        public var chunkSize: Int64?
        public var nextStreamPosition: Box.Events.NextStreamPosition?
        public var entries: [Box.Event]?

        public init(chunkSize: Int64? = nil, nextStreamPosition: Box.Events.NextStreamPosition? = nil, entries: [Box.Event]? = nil) {
            self.chunkSize = chunkSize
            self.nextStreamPosition = nextStreamPosition
            self.entries = entries
        }
    }
}

extension Box.Events.NextStreamPosition {
    public static var coder: Box.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Box.Events {
    public enum NextStreamPosition: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Collections: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64?
        public var limit: Int64?
        public var offset: Int64?
        public var order: [Box.Collections.Order]?
        public var entries: [Box.Collection]?

        public init(totalCount: Int64? = nil, limit: Int64? = nil, offset: Int64? = nil, order: [Box.Collections.Order]? = nil, entries: [Box.Collection]? = nil) {
            self.totalCount = totalCount
            self.limit = limit
            self.offset = offset
            self.order = order
            self.entries = entries
        }
    }
}

extension Box.Collections.Order.Direction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ASC": .asc
            case "DESC": .desc
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .asc: "ASC"
        case .desc: "DESC"
        case .other(let value): value
        }
    }
}

extension Box.Collections.Order {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}

extension Box.Collections {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Order: Hashable, Sendable, JSON.Coded {
        public var by: String?
        public var direction: Box.Collections.Order.Direction?

        public init(by: String? = nil, direction: Box.Collections.Order.Direction? = nil) {
            self.by = by
            self.direction = direction
        }
    }
}

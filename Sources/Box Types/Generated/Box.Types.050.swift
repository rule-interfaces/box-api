public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GroupMemberships: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64?
        public var limit: Int64?
        public var offset: Int64?
        public var order: [Box.GroupMemberships.Order]?
        public var entries: [Box.GroupMembership]?

        public init(totalCount: Int64? = nil, limit: Int64? = nil, offset: Int64? = nil, order: [Box.GroupMemberships.Order]? = nil, entries: [Box.GroupMembership]? = nil) {
            self.totalCount = totalCount
            self.limit = limit
            self.offset = offset
            self.order = order
            self.entries = entries
        }
    }
}

extension Box.GroupMemberships.Order.Direction {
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

extension Box.GroupMemberships.Order {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}

extension Box.GroupMemberships {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Order: Hashable, Sendable, JSON.Coded {
        public var by: String?
        public var direction: Box.GroupMemberships.Order.Direction?

        public init(by: String? = nil, direction: Box.GroupMemberships.Order.Direction? = nil) {
            self.by = by
            self.direction = direction
        }
    }
}

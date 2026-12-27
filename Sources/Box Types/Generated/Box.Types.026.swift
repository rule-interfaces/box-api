public import Box_Types_1
public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Users: Hashable, Sendable, JSON.Coded {
        public var limit: Int64?
        public var nextMarker: String?
        public var prevMarker: String?
        public var totalCount: Int64?
        public var offset: Int64?
        public var order: [Box.Users.Order]?
        public var entries: [Box.UserFull]?

        public init(
            limit: Int64? = nil,
            nextMarker: String? = nil,
            prevMarker: String? = nil,
            totalCount: Int64? = nil,
            offset: Int64? = nil,
            order: [Box.Users.Order]? = nil,
            entries: [Box.UserFull]? = nil
        ) {
            self.limit = limit
            self.nextMarker = nextMarker
            self.prevMarker = prevMarker
            self.totalCount = totalCount
            self.offset = offset
            self.order = order
            self.entries = entries
        }
    }
}

extension Box.Users.Order.Direction {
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

extension Box.Users.Order {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}

extension Box.Users {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Order: Hashable, Sendable, JSON.Coded {
        public var by: String?
        public var direction: Box.Users.Order.Direction?

        public init(by: String? = nil, direction: Box.Users.Order.Direction? = nil) {
            self.by = by
            self.direction = direction
        }
    }
}

public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DevicePinners: Hashable, Sendable, JSON.Coded {
        public var entries: [Box.DevicePinner]?
        public var limit: Int64?
        public var nextMarker: Int64?
        public var order: [Box.DevicePinners.Order]?

        public init(entries: [Box.DevicePinner]? = nil, limit: Int64? = nil, nextMarker: Int64? = nil, order: [Box.DevicePinners.Order]? = nil) {
            self.entries = entries
            self.limit = limit
            self.nextMarker = nextMarker
            self.order = order
        }
    }
}

extension Box.DevicePinners.Order.Direction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "asc": .asc
            case "desc": .desc
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .asc: "asc"
        case .desc: "desc"
        case .other(let value): value
        }
    }
}

extension Box.DevicePinners.Order {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}

extension Box.DevicePinners {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Order: Hashable, Sendable, JSON.Coded {
        public var by: String?
        public var direction: Box.DevicePinners.Order.Direction?

        public init(by: String? = nil, direction: Box.DevicePinners.Order.Direction? = nil) {
            self.by = by
            self.direction = direction
        }
    }
}

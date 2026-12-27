public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CollaborationAllowlistEntry: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: String?
        public var domain: String?
        public var direction: Box.CollaborationAllowlistEntry.Direction?
        public var enterprise: Box.CollaborationAllowlistEntry.Enterprise?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String? = nil,
            type: String? = nil,
            domain: String? = nil,
            direction: Box.CollaborationAllowlistEntry.Direction? = nil,
            enterprise: Box.CollaborationAllowlistEntry.Enterprise? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.type = type
            self.domain = domain
            self.direction = direction
            self.enterprise = enterprise
            self.createdAt = createdAt
        }
    }
}

extension Box.CollaborationAllowlistEntry.Direction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "inbound": .inbound
            case "outbound": .outbound
            case "both": .both
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inbound: "inbound"
        case .outbound: "outbound"
        case .both: "both"
        case .other(let value): value
        }
    }
}

extension Box.CollaborationAllowlistEntry {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inbound
        case outbound
        case both
        case other(String)
    }
}

extension Box.CollaborationAllowlistEntry {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Enterprise: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: String?
        public var name: String?

        public init(id: String? = nil, type: String? = nil, name: String? = nil) {
            self.id = id
            self.type = type
            self.name = name
        }
    }
}

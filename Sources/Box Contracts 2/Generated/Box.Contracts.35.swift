public import Box_Types
public import Box_Types_1
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension BoxContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CollaborationWhitelistEntries: CollaborationWhitelistEntries.Interface, Sendable {
        public protocol Interface {
            func get(_ query: BoxContracts2.CollaborationWhitelistEntries.Request.GetQuery) async throws(Box.Failure) -> Box.CollaborationAllowlistEntries
            func create(_ request: BoxContracts2.CollaborationWhitelistEntries.Request.Create) async throws(Box.Failure) -> Box.CollaborationAllowlistEntry
            func get(collaborationWhitelistEntryId: String) async throws(Box.Failure) -> Box.CollaborationAllowlistEntry
            func delete(collaborationWhitelistEntryId: String) async throws(Box.Failure)
        }
    }
}

extension BoxContracts2.CollaborationWhitelistEntries: HTTP.Interface {}

extension BoxContracts2.CollaborationWhitelistEntries.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/collaboration_whitelist_entries"
        HTTP.Query.form(BoxContracts2.CollaborationWhitelistEntries.Request.GetQuery.self)
    }
}

extension BoxContracts2.CollaborationWhitelistEntries.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2.0/collaboration_whitelist_entries"
        HTTP.Body.json(BoxContracts2.CollaborationWhitelistEntries.Request.Create.self)
    }
}

extension BoxContracts2.CollaborationWhitelistEntries.GetCollaborationWhitelistEntryId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/collaboration_whitelist_entries"
        \.collaborationWhitelistEntryId
    }
}

extension BoxContracts2.CollaborationWhitelistEntries.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2.0/collaboration_whitelist_entries"
        \.collaborationWhitelistEntryId
    }
}

extension BoxContracts2.CollaborationWhitelistEntries {
    public enum Request {}
}

extension BoxContracts2.CollaborationWhitelistEntries.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var marker: String?
        public var limit: Int64?

        public init(marker: String? = nil, limit: Int64? = nil) {
            self.marker = marker
            self.limit = limit
        }
    }
}

extension BoxContracts2.CollaborationWhitelistEntries.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public var direction: BoxContracts2.CollaborationWhitelistEntries.Request.Create.Direction

        public init(domain: String, direction: BoxContracts2.CollaborationWhitelistEntries.Request.Create.Direction) {
            self.domain = domain
            self.direction = direction
        }
    }
}

extension BoxContracts2.CollaborationWhitelistEntries.Request.Create.Direction {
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

extension BoxContracts2.CollaborationWhitelistEntries.Request.Create {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inbound
        case outbound
        case both
        case other(String)
    }
}

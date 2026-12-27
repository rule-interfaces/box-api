public import Box_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension BoxContracts1.MetadataQueries {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ExecuteRead: ExecuteRead.Interface, Sendable {
        public protocol Interface {
            func create(_ request: BoxContracts1.MetadataQueries.ExecuteRead.Request.Create) async throws(Box.Failure) -> Box.MetadataQueryResults
        }
    }
}

extension BoxContracts1.MetadataQueries.ExecuteRead: HTTP.Interface {}

extension BoxContracts1.MetadataQueries.ExecuteRead.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2.0/metadata_queries/execute_read"
        HTTP.Body.json(BoxContracts1.MetadataQueries.ExecuteRead.Request.Create.self)
    }
}

extension BoxContracts1.MetadataQueries.ExecuteRead {
    public enum Request {}
}

extension BoxContracts1.MetadataQueries.ExecuteRead.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var from: String
        public var ancestorFolderId: String
        public var query: String?
        public var queryParams: [String: JSON]?
        public var orderBy: [BoxContracts1.MetadataQueries.ExecuteRead.Request.Create.OrderBy]?
        public var limit: Int64?
        public var marker: String?
        public var fields: [String]?

        public init(
            from: String,
            ancestorFolderId: String,
            query: String? = nil,
            queryParams: [String: JSON]? = nil,
            orderBy: [BoxContracts1.MetadataQueries.ExecuteRead.Request.Create.OrderBy]? = nil,
            limit: Int64? = nil,
            marker: String? = nil,
            fields: [String]? = nil
        ) {
            self.from = from
            self.ancestorFolderId = ancestorFolderId
            self.query = query
            self.queryParams = queryParams
            self.orderBy = orderBy
            self.limit = limit
            self.marker = marker
            self.fields = fields
        }
    }
}

extension BoxContracts1.MetadataQueries.ExecuteRead.Request.Create.OrderBy.Direction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ASC": .asc2
            case "DESC": .desc2
            case "asc": .asc
            case "desc": .desc
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .asc2: "ASC"
        case .desc2: "DESC"
        case .asc: "asc"
        case .desc: "desc"
        case .other(let value): value
        }
    }
}

extension BoxContracts1.MetadataQueries.ExecuteRead.Request.Create.OrderBy {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc2
        case desc2
        case asc
        case desc
        case other(String)
    }
}

extension BoxContracts1.MetadataQueries.ExecuteRead.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderBy: Hashable, Sendable, JSON.Coded {
        public var fieldKey: String?
        public var direction: BoxContracts1.MetadataQueries.ExecuteRead.Request.Create.OrderBy.Direction?

        public init(fieldKey: String? = nil, direction: BoxContracts1.MetadataQueries.ExecuteRead.Request.Create.OrderBy.Direction? = nil) {
            self.fieldKey = fieldKey
            self.direction = direction
        }
    }
}

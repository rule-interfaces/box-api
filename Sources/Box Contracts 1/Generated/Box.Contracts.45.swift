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
import JSON

extension BoxContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func get(_ query: BoxContracts1.Search.Request.GetQuery) async throws(Box.Failure) -> Box.SearchResultsResponse
        }
    }
}

extension BoxContracts1.Search: HTTP.Interface {}

extension BoxContracts1.Search.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/search"
        HTTP.Query.form(BoxContracts1.Search.Request.GetQuery.self).minimum(1, "mdfilters") { $0.mdfilters?.count }
    }
}

extension BoxContracts1.Search {
    public enum Request {}
}

extension BoxContracts1.Search.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var query: String?
        public var scope: BoxContracts1.Search.Request.GetQuery.Scope?
        public var fileExtensions: Box.Joined<String>?
        public var createdAtRange: Box.Joined<String>?
        public var updatedAtRange: Box.Joined<String>?
        public var sizeRange: Box.Joined<Int64>?
        public var ownerUserIds: Box.Joined<String>?
        public var recentUpdaterUserIds: Box.Joined<String>?
        public var ancestorFolderIds: Box.Joined<String>?
        public var contentTypes: Box.Joined<BoxContracts1.Search.Request.GetQuery.ContentTypes>?
        public var type: BoxContracts1.Search.Request.GetQuery.TypeValue?
        public var trashContent: BoxContracts1.Search.Request.GetQuery.TrashContent?
        public var mdfilters: [Box.MetadataFilterForm]?
        public var sort: BoxContracts1.Search.Request.GetQuery.Sort?
        public var direction: BoxContracts1.Search.Request.GetQuery.Direction?
        public var limit: Int64?
        public var includeRecentSharedLinks: Bool?
        public var fields: Box.Joined<String>?
        public var offset: Int64?
        public var deleterUserIds: [String]?
        public var deletedAtRange: [String]?

        public init(
            query: String? = nil,
            scope: BoxContracts1.Search.Request.GetQuery.Scope? = nil,
            fileExtensions: Box.Joined<String>? = nil,
            createdAtRange: Box.Joined<String>? = nil,
            updatedAtRange: Box.Joined<String>? = nil,
            sizeRange: Box.Joined<Int64>? = nil,
            ownerUserIds: Box.Joined<String>? = nil,
            recentUpdaterUserIds: Box.Joined<String>? = nil,
            ancestorFolderIds: Box.Joined<String>? = nil,
            contentTypes: Box.Joined<BoxContracts1.Search.Request.GetQuery.ContentTypes>? = nil,
            type: BoxContracts1.Search.Request.GetQuery.TypeValue? = nil,
            trashContent: BoxContracts1.Search.Request.GetQuery.TrashContent? = nil,
            mdfilters: [Box.MetadataFilterForm]? = nil,
            sort: BoxContracts1.Search.Request.GetQuery.Sort? = nil,
            direction: BoxContracts1.Search.Request.GetQuery.Direction? = nil,
            limit: Int64? = nil,
            includeRecentSharedLinks: Bool? = nil,
            fields: Box.Joined<String>? = nil,
            offset: Int64? = nil,
            deleterUserIds: [String]? = nil,
            deletedAtRange: [String]? = nil
        ) {
            self.query = query
            self.scope = scope
            self.fileExtensions = fileExtensions
            self.createdAtRange = createdAtRange
            self.updatedAtRange = updatedAtRange
            self.sizeRange = sizeRange
            self.ownerUserIds = ownerUserIds
            self.recentUpdaterUserIds = recentUpdaterUserIds
            self.ancestorFolderIds = ancestorFolderIds
            self.contentTypes = contentTypes
            self.type = type
            self.trashContent = trashContent
            self.mdfilters = mdfilters
            self.sort = sort
            self.direction = direction
            self.limit = limit
            self.includeRecentSharedLinks = includeRecentSharedLinks
            self.fields = fields
            self.offset = offset
            self.deleterUserIds = deleterUserIds
            self.deletedAtRange = deletedAtRange
        }
    }
}

extension BoxContracts1.Search.Request.GetQuery.Scope {
    public var description: String { rawValue }
}

extension BoxContracts1.Search.Request.GetQuery.ContentTypes {
    public var description: String { rawValue }
}

extension BoxContracts1.Search.Request.GetQuery.TypeValue {
    public var description: String { rawValue }
}

extension BoxContracts1.Search.Request.GetQuery.TrashContent {
    public var description: String { rawValue }
}

extension BoxContracts1.Search.Request.GetQuery.Sort {
    public var description: String { rawValue }
}

extension BoxContracts1.Search.Request.GetQuery.Direction {
    public var description: String { rawValue }
}

extension BoxContracts1.Search.Request.GetQuery {
    public enum Scope: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case userContent = "user_content"
        case enterpriseContent = "enterprise_content"
    }
}

extension BoxContracts1.Search.Request.GetQuery {
    public enum ContentTypes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case name
        case description
        case fileContent = "file_content"
        case comments
        case tags
    }
}

extension BoxContracts1.Search.Request.GetQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case file
        case folder
        case webLink = "web_link"
    }
}

extension BoxContracts1.Search.Request.GetQuery {
    public enum TrashContent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case nonTrashedOnly = "non_trashed_only"
        case trashedOnly = "trashed_only"
        case allItems = "all_items"
    }
}

extension BoxContracts1.Search.Request.GetQuery {
    public enum Sort: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case modifiedAt = "modified_at"
        case relevance
    }
}

extension BoxContracts1.Search.Request.GetQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case desc = "DESC"
        case asc = "ASC"
    }
}

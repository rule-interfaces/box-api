public import Box_Types_1
public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchResultsWithSharedLinks: Hashable, Sendable, JSON.Coded {
        public let type: Box.SearchResultsWithSharedLinks.TypeValue
        public var totalCount: Int64?
        public var limit: Int64?
        public var offset: Int64?
        public var entries: [Box.SearchResultWithSharedLink]?

        public init(totalCount: Int64? = nil, limit: Int64? = nil, offset: Int64? = nil, entries: [Box.SearchResultWithSharedLink]? = nil) {
            self.totalCount = totalCount
            self.limit = limit
            self.offset = offset
            self.entries = entries
            self.type = .searchResultsWithSharedLinks
        }

        private init(type: Box.SearchResultsWithSharedLinks.TypeValue, totalCount: Int64?, limit: Int64?, offset: Int64?, entries: [Box.SearchResultWithSharedLink]?) {
            self.type = type
            self.totalCount = totalCount
            self.limit = limit
            self.offset = offset
            self.entries = entries
        }
    }
}

extension Box.SearchResultsWithSharedLinks.TypeValue {
    public var description: String { rawValue }
}

extension Box.SearchResultsWithSharedLinks {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case searchResultsWithSharedLinks = "search_results_with_shared_links"
    }
}

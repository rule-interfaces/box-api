public import Box_Types_1
public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchResults: Hashable, Sendable, JSON.Coded {
        public let type: Box.SearchResults.TypeValue
        public var totalCount: Int64?
        public var limit: Int64?
        public var offset: Int64?
        public var entries: [Box.SearchResultItem]?

        public init(totalCount: Int64? = nil, limit: Int64? = nil, offset: Int64? = nil, entries: [Box.SearchResultItem]? = nil) {
            self.totalCount = totalCount
            self.limit = limit
            self.offset = offset
            self.entries = entries
            self.type = .searchResultsItems
        }

        private init(type: Box.SearchResults.TypeValue, totalCount: Int64?, limit: Int64?, offset: Int64?, entries: [Box.SearchResultItem]?) {
            self.type = type
            self.totalCount = totalCount
            self.limit = limit
            self.offset = offset
            self.entries = entries
        }
    }
}

extension Box.SearchResults.TypeValue {
    public var description: String { rawValue }
}

extension Box.SearchResults {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case searchResultsItems = "search_results_items"
    }
}

public import Box_Types_1
public import JSON

extension Box {
    public enum SearchResultsResponse: Hashable, Sendable, JSON.Coded {
        indirect case searchResults(Box.SearchResults)
        indirect case searchResultsWithSharedLinks(Box.SearchResultsWithSharedLinks)
        case other(JSON)
    }
}

extension Box.SearchResultsResponse {
    public static var coder: Box.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("search_results_items") { return .searchResults(try Box.SearchResults.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("search_results_with_shared_links") { return .searchResultsWithSharedLinks(try Box.SearchResultsWithSharedLinks.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .searchResults(let value): try Box.SearchResults.coder.json(value)
                case .searchResultsWithSharedLinks(let value): try Box.SearchResultsWithSharedLinks.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

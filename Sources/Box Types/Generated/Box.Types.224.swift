public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchResultWithSharedLink: Hashable, Sendable, JSON.Coded {
        public var accessibleViaSharedLink: String?
        public var item: Box.SearchResultWithSharedLinkItem?
        public var type: String?

        public init(accessibleViaSharedLink: String? = nil, item: Box.SearchResultWithSharedLinkItem? = nil, type: String? = nil) {
            self.accessibleViaSharedLink = accessibleViaSharedLink
            self.item = item
            self.type = type
        }
    }
}

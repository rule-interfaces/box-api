public import Box_Contracts_1
public import Box_Types
public import Box_Types_1
public import Form

extension Box.Path {
    public struct Search: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path {
    public var search: Box.Path.Search { .init(contract: contract) }
}

extension Box.Path.Search {
    public func get(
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
    ) async throws(Box.Failure) -> Box.SearchResultsResponse {
        try await self.contract.search.get(
            BoxContracts1.Search.Request.GetQuery(
                query: query,
                scope: scope,
                fileExtensions: fileExtensions,
                createdAtRange: createdAtRange,
                updatedAtRange: updatedAtRange,
                sizeRange: sizeRange,
                ownerUserIds: ownerUserIds,
                recentUpdaterUserIds: recentUpdaterUserIds,
                ancestorFolderIds: ancestorFolderIds,
                contentTypes: contentTypes,
                type: type,
                trashContent: trashContent,
                mdfilters: mdfilters,
                sort: sort,
                direction: direction,
                limit: limit,
                includeRecentSharedLinks: includeRecentSharedLinks,
                fields: fields,
                offset: offset,
                deleterUserIds: deleterUserIds,
                deletedAtRange: deletedAtRange
            )
        )
    }
}

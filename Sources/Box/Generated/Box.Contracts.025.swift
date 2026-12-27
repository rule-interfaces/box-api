public import Box_Contracts_1
public import Box_Types
public import JSON

extension Box.Path.MetadataQueries {
    public struct ExecuteRead: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path.MetadataQueries {
    public var executeRead: Box.Path.MetadataQueries.ExecuteRead { .init(contract: contract) }
}

extension Box.Path.MetadataQueries.ExecuteRead {
    public func create(
        from: String,
        ancestorFolderId: String,
        query: String? = nil,
        queryParams: [String: JSON]? = nil,
        orderBy: [BoxContracts1.MetadataQueries.ExecuteRead.Request.Create.OrderBy]? = nil,
        limit: Int64? = nil,
        marker: String? = nil,
        fields: [String]? = nil
    ) async throws(Box.Failure) -> Box.MetadataQueryResults {
        try await self.contract.metadataQueries.executeRead.create(
            BoxContracts1.MetadataQueries.ExecuteRead.Request.Create(
                from: from,
                ancestorFolderId: ancestorFolderId,
                query: query,
                queryParams: queryParams,
                orderBy: orderBy,
                limit: limit,
                marker: marker,
                fields: fields
            )
        )
    }
}

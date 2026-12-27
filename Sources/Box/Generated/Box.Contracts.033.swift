public import Box_Contracts_1
public import Box_Types
public import Form

extension Box.Path {
    public struct Collaborations: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path {
    public var collaborations: Box.Path.Collaborations { .init(contract: contract) }
}

extension Box.Path.Collaborations {
    public func list(fields: Box.Joined<String>? = nil, offset: Int64? = nil, limit: Int64? = nil) async throws(Box.Failure) -> Box.CollaborationsOffsetPaginated {
        try await self.contract.collaborations.list(BoxContracts1.Collaborations.Request.ListQuery(fields: fields, offset: offset, limit: limit))
    }

    public func create(_ query: BoxContracts1.Collaborations.Request.CreateQuery, _ request: BoxContracts1.Collaborations.Request.Create) async throws(Box.Failure) -> Box.Collaboration {
        try await self.contract.collaborations.create(query, request)
    }
}

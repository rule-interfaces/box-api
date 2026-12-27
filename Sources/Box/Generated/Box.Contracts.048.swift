import Box_Contracts_2
public import Box_Types
public import Box_Types_1
public import Form

extension Box.Path {
    public struct Collections: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path {
    public var collections: Box.Path.Collections { .init(contract: contract) }
}

extension Box.Path.Collections {
    public func list(fields: Box.Joined<String>? = nil, offset: Int64? = nil, limit: Int64? = nil) async throws(Box.Failure) -> Box.Collections {
        try await self.contract.collections.list(BoxContracts2.Collections.Request.ListQuery(fields: fields, offset: offset, limit: limit))
    }
}

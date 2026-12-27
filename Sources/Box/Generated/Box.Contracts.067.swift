import Box_Contracts_2
public import Box_Types

extension Box.Path {
    public struct SignTemplates: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path {
    public var signTemplates: Box.Path.SignTemplates { .init(contract: contract) }
}

extension Box.Path.SignTemplates {
    public func get(marker: String? = nil, limit: Int64? = nil) async throws(Box.Failure) -> Box.SignTemplates {
        try await self.contract.signTemplates.get(BoxContracts2.SignTemplates.Request.GetQuery(marker: marker, limit: limit))
    }
}

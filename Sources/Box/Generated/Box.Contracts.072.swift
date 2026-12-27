import Box_Contracts_2
public import Box_Types

extension Box.Path {
    public struct Workflows: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path {
    public var workflows: Box.Path.Workflows { .init(contract: contract) }
}

extension Box.Path.Workflows {
    public func get(folderId: String, triggerType: String? = nil, limit: Int64? = nil, marker: String? = nil) async throws(Box.Failure) -> Box.Workflows {
        try await self.contract.workflows.get(BoxContracts2.Workflows.Request.GetQuery(folderId: folderId, triggerType: triggerType, limit: limit, marker: marker))
    }
}

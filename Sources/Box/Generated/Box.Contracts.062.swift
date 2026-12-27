import Box_Contracts_2
public import Box_Types
public import Form

extension Box.Path {
    public struct StoragePolicies: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path {
    public var storagePolicies: Box.Path.StoragePolicies { .init(contract: contract) }
}

extension Box.Path.StoragePolicies {
    public func get(fields: Box.Joined<String>? = nil, marker: String? = nil, limit: Int64? = nil) async throws(Box.Failure) -> Box.StoragePolicies {
        try await self.contract.storagePolicies.get(BoxContracts2.StoragePolicies.Request.GetQuery(fields: fields, marker: marker, limit: limit))
    }
}

import Box_Contracts_2
public import Box_Types
public import Box_Types_1

extension Box.Path {
    public struct Collection: Sendable {
        package let contract: BoxContracts.API
        package let collectionId: String
    }
}

extension Box.Path {
    public func collection(_ collectionId: String) -> Box.Path.Collection { .init(contract: contract, collectionId: collectionId) }
}

extension Box.Path.Collection {
    public func get() async throws(Box.Failure) -> Box.Collection { try await self.contract.collections.get(collectionId: self.collectionId) }
}

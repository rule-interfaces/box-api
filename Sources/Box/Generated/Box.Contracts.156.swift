public import Box_Types

extension Box.Path {
    public struct Enterprise: Sendable {
        package let contract: BoxContracts.API
        package let enterpriseId: String
    }
}

extension Box.Path {
    public func enterprise(_ enterpriseId: String) -> Box.Path.Enterprise { .init(contract: contract, enterpriseId: enterpriseId) }
}

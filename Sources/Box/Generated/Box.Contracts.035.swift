public import Box_Contracts_2
public import Form

extension Box.Path {
    public struct Invites: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path {
    public var invites: Box.Path.Invites { .init(contract: contract) }
}

extension Box.Path.Invites {
    public func create(
        enterprise: BoxContracts2.Invites.Request.Create.Enterprise,
        actionableBy: BoxContracts2.Invites.Request.Create.ActionableBy,
        fields: Box.Joined<String>? = nil,
        isAutoRollInEnabled: Bool? = nil
    ) async throws(Box.Failure) -> Box.Invite {
        try await self.contract.invites.create(
            BoxContracts2.Invites.Request.CreateQuery(fields: fields),
            BoxContracts2.Invites.Request.Create(enterprise: enterprise, actionableBy: actionableBy, isAutoRollInEnabled: isAutoRollInEnabled)
        )
    }
}

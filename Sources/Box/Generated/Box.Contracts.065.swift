public import Box_Contracts_2
public import Box_Types
public import Box_Types_1

extension Box.Path {
    public struct TermsOfServiceUserStatuses: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path {
    public var termsOfServiceUserStatuses: Box.Path.TermsOfServiceUserStatuses { .init(contract: contract) }
}

extension Box.Path.TermsOfServiceUserStatuses {
    public func list(tosId: String, userId: String? = nil) async throws(Box.Failure) -> Box.TermsOfServiceUserStatuses {
        try await self.contract.termsOfServiceUserStatuses.list(BoxContracts2.TermsOfServiceUserStatuses.Request.ListQuery(tosId: tosId, userId: userId))
    }

    public func create(
        tos: BoxContracts2.TermsOfServiceUserStatuses.Request.Create.Tos,
        user: BoxContracts2.TermsOfServiceUserStatuses.Request.Create.User,
        isAccepted: Bool
    ) async throws(Box.Failure) -> Box.TermsOfServiceUserStatus {
        try await self.contract.termsOfServiceUserStatuses.create(BoxContracts2.TermsOfServiceUserStatuses.Request.Create(tos: tos, user: user, isAccepted: isAccepted))
    }
}

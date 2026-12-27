import Box_Contracts_2
public import Box_Types
public import Box_Types_1

extension Box.Path {
    public struct TermsOfServiceUserStatus: Sendable {
        package let contract: BoxContracts.API
        package let termsOfServiceUserStatusId: String
    }
}

extension Box.Path {
    public func termsOfServiceUserStatus(_ termsOfServiceUserStatusId: String) -> Box.Path.TermsOfServiceUserStatus {
        .init(contract: contract, termsOfServiceUserStatusId: termsOfServiceUserStatusId)
    }
}

extension Box.Path.TermsOfServiceUserStatus {
    public func update(isAccepted: Bool) async throws(Box.Failure) -> Box.TermsOfServiceUserStatus {
        try await self.contract.termsOfServiceUserStatuses.update(
            termsOfServiceUserStatusId: self.termsOfServiceUserStatusId,
            BoxContracts2.TermsOfServiceUserStatuses.Request.Update(isAccepted: isAccepted)
        )
    }
}

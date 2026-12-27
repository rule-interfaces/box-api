public import Box_Contracts_2
public import Box_Types
public import Box_Types_1

extension Box.Path {
    public struct TermsOfService: Sendable {
        package let contract: BoxContracts.API
        package let termsOfServiceId: String
    }
}

extension Box.Path {
    public func termsOfService(_ termsOfServiceId: String) -> Box.Path.TermsOfService { .init(contract: contract, termsOfServiceId: termsOfServiceId) }
}

extension Box.Path.TermsOfService {
    public func get() async throws(Box.Failure) -> Box.TermsOfService { try await self.contract.termsOfServices.get(termsOfServiceId: self.termsOfServiceId) }

    public func update(status: BoxContracts2.TermsOfServices.Request.Update.Status, text: String) async throws(Box.Failure) -> Box.TermsOfService {
        try await self.contract.termsOfServices.update(termsOfServiceId: self.termsOfServiceId, BoxContracts2.TermsOfServices.Request.Update(status: status, text: text))
    }
}

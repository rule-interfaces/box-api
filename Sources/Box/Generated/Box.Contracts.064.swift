public import Box_Contracts_2
public import Box_Types
public import Box_Types_1

extension Box.Path {
    public struct TermsOfServices: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path {
    public var termsOfServices: Box.Path.TermsOfServices { .init(contract: contract) }
}

extension Box.Path.TermsOfServices {
    public func list(tosType: BoxContracts2.TermsOfServices.Request.ListQuery.TosType? = nil) async throws(Box.Failure) -> Box.TermsOfServices {
        try await self.contract.termsOfServices.list(BoxContracts2.TermsOfServices.Request.ListQuery(tosType: tosType))
    }

    public func create(
        status: BoxContracts2.TermsOfServices.Request.Create.Status,
        text: String,
        tosType: BoxContracts2.TermsOfServices.Request.Create.TosType? = nil
    ) async throws(Box.Failure) -> Box.TermsOfService {
        try await self.contract.termsOfServices.create(BoxContracts2.TermsOfServices.Request.Create(status: status, text: text, tosType: tosType))
    }
}

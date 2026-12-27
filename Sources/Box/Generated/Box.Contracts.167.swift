import Box_Contracts_2
public import Box_Types

extension Box.Path {
    public struct SignRequest: Sendable {
        package let contract: BoxContracts.API
        package let signRequestId: String
    }
}

extension Box.Path {
    public func signRequest(_ signRequestId: String) -> Box.Path.SignRequest { .init(contract: contract, signRequestId: signRequestId) }
}

extension Box.Path.SignRequest {
    public func cancel(reason: String? = nil) async throws(Box.Failure) -> Box.SignRequest {
        try await self.contract.signRequests.cancel(signRequestId: self.signRequestId, BoxContracts2.SignRequests.Request.Cancel(reason: reason))
    }

    public func resend() async throws(Box.Failure) { try await self.contract.signRequests.resend(signRequestId: self.signRequestId) }

    public func get() async throws(Box.Failure) -> Box.SignRequest { try await self.contract.signRequests.get(signRequestId: self.signRequestId) }
}

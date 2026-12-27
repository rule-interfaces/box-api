import Box_Contracts_2
public import Box_Types
public import Box_Types_1
public import Coder
public import Form
import Form_IETF_RFC_3339
public import IETF_RFC_3339

extension Box.Path {
    public struct LegalHoldPolicies: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path {
    public var legalHoldPolicies: Box.Path.LegalHoldPolicies { .init(contract: contract) }
}

extension Box.Path.LegalHoldPolicies {
    public func get(policyName: String? = nil, fields: Box.Joined<String>? = nil, marker: String? = nil, limit: Int64? = nil) async throws(Box.Failure) -> Box.LegalHoldPolicies {
        try await self.contract.legalHoldPolicies.get(BoxContracts2.LegalHoldPolicies.Request.GetQuery(policyName: policyName, fields: fields, marker: marker, limit: limit))
    }

    public func create(
        policyName: String,
        description: String? = nil,
        filterStartedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        filterEndedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        isOngoing: Bool? = nil
    ) async throws(Box.Failure) -> Box.LegalHoldPolicy {
        try await self.contract.legalHoldPolicies.create(
            BoxContracts2.LegalHoldPolicies.Request.Create(policyName: policyName, description: description, filterStartedAt: filterStartedAt, filterEndedAt: filterEndedAt, isOngoing: isOngoing)
        )
    }
}

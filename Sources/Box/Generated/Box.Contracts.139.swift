public import Box_Contracts_2
public import Box_Types
public import Box_Types_1
public import Form

extension Box.Path {
    public struct RetentionPolicy: Sendable {
        package let contract: BoxContracts.API
        package let retentionPolicyId: String
    }
}

extension Box.Path {
    public func retentionPolicy(_ retentionPolicyId: String) -> Box.Path.RetentionPolicy { .init(contract: contract, retentionPolicyId: retentionPolicyId) }
}

extension Box.Path.RetentionPolicy {
    public func get(fields: Box.Joined<String>? = nil) async throws(Box.Failure) -> Box.RetentionPolicy {
        try await self.contract.retentionPolicies.get(retentionPolicyId: self.retentionPolicyId, BoxContracts2.RetentionPolicies.Request.GetRetentionPolicyIdQuery(fields: fields))
    }

    public func update(
        policyName: String? = nil,
        description: String? = nil,
        dispositionAction: BoxContracts2.RetentionPolicies.Request.Update.DispositionAction? = nil,
        retentionType: String? = nil,
        retentionLength: BoxContracts2.RetentionPolicies.Request.Update.RetentionLength? = nil,
        status: String? = nil,
        canOwnerExtendRetention: Bool? = nil,
        maxExtensionLength: Box.RetentionPolicyMaxExtensionLengthRequest? = nil,
        areOwnersNotified: Bool? = nil,
        customNotificationRecipients: [Box.UserBase]? = nil
    ) async throws(Box.Failure) -> Box.RetentionPolicy {
        try await self.contract.retentionPolicies.update(
            retentionPolicyId: self.retentionPolicyId,
            BoxContracts2.RetentionPolicies.Request.Update(
                policyName: policyName,
                description: description,
                dispositionAction: dispositionAction,
                retentionType: retentionType,
                retentionLength: retentionLength,
                status: status,
                canOwnerExtendRetention: canOwnerExtendRetention,
                maxExtensionLength: maxExtensionLength,
                areOwnersNotified: areOwnersNotified,
                customNotificationRecipients: customNotificationRecipients
            )
        )
    }

    public func delete() async throws(Box.Failure) { try await self.contract.retentionPolicies.delete(retentionPolicyId: self.retentionPolicyId) }
}

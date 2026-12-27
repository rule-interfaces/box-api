public import Box_Contracts_2
public import Box_Types
public import Box_Types_1
public import Form

extension Box.Path {
    public struct RetentionPolicies: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path {
    public var retentionPolicies: Box.Path.RetentionPolicies { .init(contract: contract) }
}

extension Box.Path.RetentionPolicies {
    public func get(
        policyName: String? = nil,
        policyType: BoxContracts2.RetentionPolicies.Request.GetQuery.PolicyType? = nil,
        createdByUserId: String? = nil,
        fields: Box.Joined<String>? = nil,
        limit: Int64? = nil,
        marker: String? = nil
    ) async throws(Box.Failure) -> Box.RetentionPolicies {
        try await self.contract.retentionPolicies.get(
            BoxContracts2.RetentionPolicies.Request.GetQuery(policyName: policyName, policyType: policyType, createdByUserId: createdByUserId, fields: fields, limit: limit, marker: marker)
        )
    }

    public func create(
        policyName: String,
        policyType: BoxContracts2.RetentionPolicies.Request.Create.PolicyType,
        dispositionAction: BoxContracts2.RetentionPolicies.Request.Create.DispositionAction,
        description: String? = nil,
        retentionLength: BoxContracts2.RetentionPolicies.Request.Create.RetentionLength? = nil,
        retentionType: BoxContracts2.RetentionPolicies.Request.Create.RetentionType? = nil,
        canOwnerExtendRetention: Bool? = nil,
        maxExtensionLength: Box.RetentionPolicyMaxExtensionLengthRequest? = nil,
        areOwnersNotified: Bool? = nil,
        customNotificationRecipients: [Box.UserMini]? = nil
    ) async throws(Box.Failure) -> Box.RetentionPolicy {
        try await self.contract.retentionPolicies.create(
            BoxContracts2.RetentionPolicies.Request.Create(
                policyName: policyName,
                policyType: policyType,
                dispositionAction: dispositionAction,
                description: description,
                retentionLength: retentionLength,
                retentionType: retentionType,
                canOwnerExtendRetention: canOwnerExtendRetention,
                maxExtensionLength: maxExtensionLength,
                areOwnersNotified: areOwnersNotified,
                customNotificationRecipients: customNotificationRecipients
            )
        )
    }
}

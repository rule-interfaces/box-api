public import Box_Contracts_1
public import Form

extension Box.Path {
    public struct User: Sendable {
        package let contract: BoxContracts.API
        package let userId: String
    }
}

extension Box.Path {
    public func user(_ userId: String) -> Box.Path.User { .init(contract: contract, userId: userId) }
}

extension Box.Path.User {
    public func get(fields: Box.Joined<String>? = nil) async throws(Box.Failure) -> Box.UserFull {
        try await self.contract.users.get(userId: self.userId, BoxContracts1.Users.Request.GetQuery(fields: fields))
    }

    public func update(
        fields: Box.Joined<String>? = nil,
        enterprise: String? = nil,
        notify: Bool? = nil,
        name: String? = nil,
        login: String? = nil,
        role: BoxContracts1.Users.Request.Update.Role? = nil,
        language: String? = nil,
        isSyncEnabled: Bool? = nil,
        jobTitle: String? = nil,
        phone: String? = nil,
        address: String? = nil,
        trackingCodes: [Box.TrackingCode]? = nil,
        canSeeManagedUsers: Bool? = nil,
        timezone: String? = nil,
        isExternalCollabRestricted: Bool? = nil,
        isExemptFromDeviceLimits: Bool? = nil,
        isExemptFromLoginVerification: Bool? = nil,
        isPasswordResetRequired: Bool? = nil,
        isCollaboratedContentAvailableWhenOwnerInactive: Bool? = nil,
        status: BoxContracts1.Users.Request.Update.Status? = nil,
        spaceAmount: Int64? = nil,
        notificationEmail: BoxContracts1.Users.Request.Update.NotificationEmail? = nil,
        externalAppUserId: String? = nil
    ) async throws(Box.Failure) -> Box.UserFull {
        try await self.contract.users.update(
            userId: self.userId,
            BoxContracts1.Users.Request.UpdateQuery(fields: fields),
            BoxContracts1.Users.Request.Update(
                enterprise: enterprise,
                notify: notify,
                name: name,
                login: login,
                role: role,
                language: language,
                isSyncEnabled: isSyncEnabled,
                jobTitle: jobTitle,
                phone: phone,
                address: address,
                trackingCodes: trackingCodes,
                canSeeManagedUsers: canSeeManagedUsers,
                timezone: timezone,
                isExternalCollabRestricted: isExternalCollabRestricted,
                isExemptFromDeviceLimits: isExemptFromDeviceLimits,
                isExemptFromLoginVerification: isExemptFromLoginVerification,
                isPasswordResetRequired: isPasswordResetRequired,
                isCollaboratedContentAvailableWhenOwnerInactive: isCollaboratedContentAvailableWhenOwnerInactive,
                status: status,
                spaceAmount: spaceAmount,
                notificationEmail: notificationEmail,
                externalAppUserId: externalAppUserId
            )
        )
    }

    public func delete(notify: Bool? = nil, force: Bool? = nil) async throws(Box.Failure) {
        try await self.contract.users.delete(userId: self.userId, BoxContracts1.Users.Request.DeleteQuery(notify: notify, force: force))
    }
}

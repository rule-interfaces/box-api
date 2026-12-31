public import Box_Contracts_1
public import Form

extension Box.Path {
    public struct Users: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path {
    public var users: Box.Path.Users { .init(contract: contract) }
}

extension Box.Path.Users {
    public func list(
        filterTerm: String? = nil,
        userType: BoxContracts1.Users.Request.ListQuery.UserType? = nil,
        externalAppUserId: String? = nil,
        fields: Box.Joined<String>? = nil,
        offset: Int64? = nil,
        limit: Int64? = nil,
        usemarker: Bool? = nil,
        marker: String? = nil
    ) async throws(Box.Failure) -> Box.Users {
        try await self.contract.users.list(
            BoxContracts1.Users.Request.ListQuery(
                filterTerm: filterTerm,
                userType: userType,
                externalAppUserId: externalAppUserId,
                fields: fields,
                offset: offset,
                limit: limit,
                usemarker: usemarker,
                marker: marker
            )
        )
    }

    public func create(
        name: String,
        fields: Box.Joined<String>? = nil,
        login: String? = nil,
        isPlatformAccessOnly: Bool? = nil,
        role: BoxContracts1.Users.Request.Create.Role? = nil,
        language: String? = nil,
        isSyncEnabled: Bool? = nil,
        jobTitle: String? = nil,
        phone: String? = nil,
        address: String? = nil,
        spaceAmount: Int64? = nil,
        trackingCodes: [Box.TrackingCode]? = nil,
        canSeeManagedUsers: Bool? = nil,
        timezone: String? = nil,
        isExternalCollabRestricted: Bool? = nil,
        isExemptFromDeviceLimits: Bool? = nil,
        isExemptFromLoginVerification: Bool? = nil,
        status: BoxContracts1.Users.Request.Create.Status? = nil,
        externalAppUserId: String? = nil
    ) async throws(Box.Failure) -> Box.UserFull {
        try await self.contract.users.create(
            BoxContracts1.Users.Request.CreateQuery(fields: fields),
            BoxContracts1.Users.Request.Create(
                name: name,
                login: login,
                isPlatformAccessOnly: isPlatformAccessOnly,
                role: role,
                language: language,
                isSyncEnabled: isSyncEnabled,
                jobTitle: jobTitle,
                phone: phone,
                address: address,
                spaceAmount: spaceAmount,
                trackingCodes: trackingCodes,
                canSeeManagedUsers: canSeeManagedUsers,
                timezone: timezone,
                isExternalCollabRestricted: isExternalCollabRestricted,
                isExemptFromDeviceLimits: isExemptFromDeviceLimits,
                isExemptFromLoginVerification: isExemptFromLoginVerification,
                status: status,
                externalAppUserId: externalAppUserId
            )
        )
    }
}

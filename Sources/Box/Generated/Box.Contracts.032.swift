public import Box_Contracts_1
public import Box_Types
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

    public func create(_ query: BoxContracts1.Users.Request.CreateQuery, _ request: BoxContracts1.Users.Request.Create) async throws(Box.Failure) -> Box.UserFull {
        try await self.contract.users.create(query, request)
    }
}

public import Box_Contracts_1
public import Box_Types

extension Box.Path.Oauth2 {
    public struct Token: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path.Oauth2 {
    public var token: Box.Path.Oauth2.Token { .init(contract: contract) }
}

extension Box.Path.Oauth2.Token {
    public func create(
        grantType: BoxContracts1.Oauth2.Token.Request.Create.GrantType,
        clientId: String? = nil,
        clientSecret: String? = nil,
        code: String? = nil,
        refreshToken: String? = nil,
        assertion: String? = nil,
        subjectToken: String? = nil,
        subjectTokenType: String? = nil,
        actorToken: String? = nil,
        actorTokenType: String? = nil,
        scope: String? = nil,
        resource: String? = nil,
        boxSubjectType: BoxContracts1.Oauth2.Token.Request.Create.BoxSubjectType? = nil,
        boxSubjectId: String? = nil,
        boxSharedLink: String? = nil
    ) async throws(Box.Failure) -> Box.AccessToken {
        try await self.contract.oauth2.token.create(
            BoxContracts1.Oauth2.Token.Request.Create(
                grantType: grantType,
                clientId: clientId,
                clientSecret: clientSecret,
                code: code,
                refreshToken: refreshToken,
                assertion: assertion,
                subjectToken: subjectToken,
                subjectTokenType: subjectTokenType,
                actorToken: actorToken,
                actorTokenType: actorTokenType,
                scope: scope,
                resource: resource,
                boxSubjectType: boxSubjectType,
                boxSubjectId: boxSubjectId,
                boxSharedLink: boxSharedLink
            )
        )
    }
}

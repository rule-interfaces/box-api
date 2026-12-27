public import Box_Types_1
public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessToken: Hashable, Sendable, JSON.Coded {
        public var accessToken: String?
        public var expiresIn: Int64?
        public var tokenType: String?
        public var restrictedTo: [Box.ResourceScope]?
        public var refreshToken: String?
        public var issuedTokenType: String?

        public init(
            accessToken: String? = nil,
            expiresIn: Int64? = nil,
            tokenType: String? = nil,
            restrictedTo: [Box.ResourceScope]? = nil,
            refreshToken: String? = nil,
            issuedTokenType: String? = nil
        ) {
            self.accessToken = accessToken
            self.expiresIn = expiresIn
            self.tokenType = tokenType
            self.restrictedTo = restrictedTo
            self.refreshToken = refreshToken
            self.issuedTokenType = issuedTokenType
        }
    }
}

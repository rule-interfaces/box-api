public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationMappingPartnerItemSlack: Hashable, Sendable, JSON.Coded {
        public let type: Box.IntegrationMappingPartnerItemSlack.TypeValue
        public var id: String
        public var slackWorkspaceId: String?
        public var slackOrgId: String?

        public init(id: String, slackWorkspaceId: String? = nil, slackOrgId: String? = nil) {
            self.id = id
            self.slackWorkspaceId = slackWorkspaceId
            self.slackOrgId = slackOrgId
            self.type = .channel
        }

        private init(type: Box.IntegrationMappingPartnerItemSlack.TypeValue, id: String, slackWorkspaceId: String?, slackOrgId: String?) {
            self.type = type
            self.id = id
            self.slackWorkspaceId = slackWorkspaceId
            self.slackOrgId = slackOrgId
        }
    }
}

extension Box.IntegrationMappingPartnerItemSlack.TypeValue {
    public var description: String { rawValue }
}

extension Box.IntegrationMappingPartnerItemSlack {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case channel
    }
}

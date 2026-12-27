public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationMappingPartnerItemTeamsCreateRequest: Hashable, Sendable, JSON.Coded {
        public var type: Box.IntegrationMappingPartnerItemTeamsCreateRequest.TypeValue
        public var id: String
        public var tenantId: String
        public var teamId: String

        public init(type: Box.IntegrationMappingPartnerItemTeamsCreateRequest.TypeValue, id: String, tenantId: String, teamId: String) {
            self.type = type
            self.id = id
            self.tenantId = tenantId
            self.teamId = teamId
        }
    }
}

extension Box.IntegrationMappingPartnerItemTeamsCreateRequest.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "channel": .channel
            case "team": .team
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .channel: "channel"
        case .team: "team"
        case .other(let value): value
        }
    }
}

extension Box.IntegrationMappingPartnerItemTeamsCreateRequest {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case channel
        case team
        case other(String)
    }
}

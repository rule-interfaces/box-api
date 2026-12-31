public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationMappingPartnerItemTeams: Hashable, Sendable, JSON.Coded {
        public var type: Box.IntegrationMappingPartnerItemTeams.TypeValue
        public var id: String
        public var tenantId: String

        public init(type: Box.IntegrationMappingPartnerItemTeams.TypeValue, id: String, tenantId: String) {
            self.type = type
            self.id = id
            self.tenantId = tenantId
        }
    }
}

extension Box.IntegrationMappingPartnerItemTeams.TypeValue {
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

extension Box.IntegrationMappingPartnerItemTeams {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case channel
        case team
        case other(String)
    }
}

public import Box_Types
public import Box_Types_1
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension BoxContracts2.IntegrationMappings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Teams: Teams.Interface, Sendable {
        public protocol Interface {
            func get(_ query: BoxContracts2.IntegrationMappings.Teams.Request.GetQuery) async throws(Box.Failure) -> Box.IntegrationMappingsTeams
            func create(_ request: BoxContracts2.IntegrationMappings.Teams.Request.Create) async throws(Box.Failure) -> Box.IntegrationMappingTeams
            func update(integrationMappingId: String, _ request: BoxContracts2.IntegrationMappings.Teams.Request.Update) async throws(Box.Failure) -> Box.IntegrationMappingTeams
            func delete(integrationMappingId: String) async throws(Box.Failure)
        }
    }
}

extension BoxContracts2.IntegrationMappings.Teams: HTTP.Interface {}

extension BoxContracts2.IntegrationMappings.Teams.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/integration_mappings/teams"
        HTTP.Query.form(BoxContracts2.IntegrationMappings.Teams.Request.GetQuery.self)
    }
}

extension BoxContracts2.IntegrationMappings.Teams.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2.0/integration_mappings/teams"
        HTTP.Body.json(BoxContracts2.IntegrationMappings.Teams.Request.Create.self)
    }
}

extension BoxContracts2.IntegrationMappings.Teams.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2.0/integration_mappings/teams"
        \.integrationMappingId
        HTTP.Body.json(BoxContracts2.IntegrationMappings.Teams.Request.Update.self)
    }
}

extension BoxContracts2.IntegrationMappings.Teams.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2.0/integration_mappings/teams"
        \.integrationMappingId
    }
}

extension BoxContracts2.IntegrationMappings.Teams {
    public enum Request {}
}

extension BoxContracts2.IntegrationMappings.Teams.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var partnerItemType: BoxContracts2.IntegrationMappings.Teams.Request.GetQuery.PartnerItemType?
        public var partnerItemId: String?
        public var boxItemId: String?
        public var boxItemType: String?

        public init(
            partnerItemType: BoxContracts2.IntegrationMappings.Teams.Request.GetQuery.PartnerItemType? = nil,
            partnerItemId: String? = nil,
            boxItemId: String? = nil,
            boxItemType: String? = nil
        ) {
            self.partnerItemType = partnerItemType
            self.partnerItemId = partnerItemId
            self.boxItemId = boxItemId
            self.boxItemType = boxItemType
        }
    }
}

extension BoxContracts2.IntegrationMappings.Teams.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var partnerItem: Box.IntegrationMappingPartnerItemTeamsCreateRequest
        public var boxItem: BoxContracts2.IntegrationMappings.Teams.Request.Create.BoxItem

        public init(partnerItem: Box.IntegrationMappingPartnerItemTeamsCreateRequest, boxItem: BoxContracts2.IntegrationMappings.Teams.Request.Create.BoxItem) {
            self.partnerItem = partnerItem
            self.boxItem = boxItem
        }
    }
}

extension BoxContracts2.IntegrationMappings.Teams.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var boxItem: BoxContracts2.IntegrationMappings.Teams.Request.Update.BoxItem?

        public init(boxItem: BoxContracts2.IntegrationMappings.Teams.Request.Update.BoxItem? = nil) {
            self.boxItem = boxItem
        }
    }
}

extension BoxContracts2.IntegrationMappings.Teams.Request.GetQuery.PartnerItemType {
    public var description: String { rawValue }
}

extension BoxContracts2.IntegrationMappings.Teams.Request.GetQuery {
    public enum PartnerItemType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case channel
        case team
    }
}

extension BoxContracts2.IntegrationMappings.Teams.Request.Create.BoxItem.TypeValue {
    public var description: String { rawValue }
}

extension BoxContracts2.IntegrationMappings.Teams.Request.Create.BoxItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case folder
    }
}

extension BoxContracts2.IntegrationMappings.Teams.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BoxItem: Hashable, Sendable, JSON.Coded {
        public let type: BoxContracts2.IntegrationMappings.Teams.Request.Create.BoxItem.TypeValue
        public var id: String

        public init(id: String) {
            self.id = id
            self.type = .folder
        }

        private init(type: BoxContracts2.IntegrationMappings.Teams.Request.Create.BoxItem.TypeValue, id: String) {
            self.type = type
            self.id = id
        }
    }
}

extension BoxContracts2.IntegrationMappings.Teams.Request.Update.BoxItem.TypeValue {
    public var description: String { rawValue }
}

extension BoxContracts2.IntegrationMappings.Teams.Request.Update.BoxItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case folder
    }
}

extension BoxContracts2.IntegrationMappings.Teams.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BoxItem: Hashable, Sendable, JSON.Coded {
        public let type: BoxContracts2.IntegrationMappings.Teams.Request.Update.BoxItem.TypeValue
        public var id: String

        public init(id: String) {
            self.id = id
            self.type = .folder
        }

        private init(type: BoxContracts2.IntegrationMappings.Teams.Request.Update.BoxItem.TypeValue, id: String) {
            self.type = type
            self.id = id
        }
    }
}

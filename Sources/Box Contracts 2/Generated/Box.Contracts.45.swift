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
    public struct Slack: Slack.Interface, Sendable {
        public protocol Interface {
            func get(_ query: BoxContracts2.IntegrationMappings.Slack.Request.GetQuery) async throws(Box.Failure) -> Box.IntegrationMappings
            func create(_ request: BoxContracts2.IntegrationMappings.Slack.Request.Create) async throws(Box.Failure) -> Box.IntegrationMapping
            func update(integrationMappingId: String, _ request: BoxContracts2.IntegrationMappings.Slack.Request.Update) async throws(Box.Failure) -> Box.IntegrationMapping
            func delete(integrationMappingId: String) async throws(Box.Failure)
        }
    }
}

extension BoxContracts2.IntegrationMappings.Slack: HTTP.Interface {}

extension BoxContracts2.IntegrationMappings.Slack.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/integration_mappings/slack"
        HTTP.Query.form(BoxContracts2.IntegrationMappings.Slack.Request.GetQuery.self)
    }
}

extension BoxContracts2.IntegrationMappings.Slack.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2.0/integration_mappings/slack"
        HTTP.Body.json(BoxContracts2.IntegrationMappings.Slack.Request.Create.self)
    }
}

extension BoxContracts2.IntegrationMappings.Slack.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2.0/integration_mappings/slack"
        \.integrationMappingId
        HTTP.Body.json(BoxContracts2.IntegrationMappings.Slack.Request.Update.self)
    }
}

extension BoxContracts2.IntegrationMappings.Slack.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2.0/integration_mappings/slack"
        \.integrationMappingId
    }
}

extension BoxContracts2.IntegrationMappings.Slack {
    public enum Request {}
}

extension BoxContracts2.IntegrationMappings.Slack.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var marker: String?
        public var limit: Int64?
        public var partnerItemType: String?
        public var partnerItemId: String?
        public var boxItemId: String?
        public var boxItemType: String?
        public var isManuallyCreated: Bool?

        public init(
            marker: String? = nil,
            limit: Int64? = nil,
            partnerItemType: String? = nil,
            partnerItemId: String? = nil,
            boxItemId: String? = nil,
            boxItemType: String? = nil,
            isManuallyCreated: Bool? = nil
        ) {
            self.marker = marker
            self.limit = limit
            self.partnerItemType = partnerItemType
            self.partnerItemId = partnerItemId
            self.boxItemId = boxItemId
            self.boxItemType = boxItemType
            self.isManuallyCreated = isManuallyCreated
        }
    }
}

extension BoxContracts2.IntegrationMappings.Slack.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var partnerItem: Box.IntegrationMappingPartnerItemSlack
        public var boxItem: Box.IntegrationMappingBoxItemSlack
        public var options: Box.IntegrationMappingSlackOptions?

        public init(partnerItem: Box.IntegrationMappingPartnerItemSlack, boxItem: Box.IntegrationMappingBoxItemSlack, options: Box.IntegrationMappingSlackOptions? = nil) {
            self.partnerItem = partnerItem
            self.boxItem = boxItem
            self.options = options
        }
    }
}

extension BoxContracts2.IntegrationMappings.Slack.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var boxItem: Box.IntegrationMappingBoxItemSlack?
        public var options: Box.IntegrationMappingSlackOptions?

        public init(boxItem: Box.IntegrationMappingBoxItemSlack? = nil, options: Box.IntegrationMappingSlackOptions? = nil) {
            self.boxItem = boxItem
            self.options = options
        }
    }
}

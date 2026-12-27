public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationMappingTeams: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.IntegrationMappingTeams.TypeValue
        public var partnerItem: Box.IntegrationMappingPartnerItemTeams
        public var boxItem: Box.IntegrationMappingTeams.BoxItem
        public var integrationType: String?
        public var isOverriddenByManualMapping: Bool?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String,
            partnerItem: Box.IntegrationMappingPartnerItemTeams,
            boxItem: Box.IntegrationMappingTeams.BoxItem,
            integrationType: String? = nil,
            isOverriddenByManualMapping: Bool? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.partnerItem = partnerItem
            self.boxItem = boxItem
            self.integrationType = integrationType
            self.isOverriddenByManualMapping = isOverriddenByManualMapping
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
            self.type = .integrationMapping
        }

        private init(
            id: String,
            type: Box.IntegrationMappingTeams.TypeValue,
            partnerItem: Box.IntegrationMappingPartnerItemTeams,
            boxItem: Box.IntegrationMappingTeams.BoxItem,
            integrationType: String?,
            isOverriddenByManualMapping: Bool?,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.id = id
            self.type = type
            self.partnerItem = partnerItem
            self.boxItem = boxItem
            self.integrationType = integrationType
            self.isOverriddenByManualMapping = isOverriddenByManualMapping
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
        }
    }
}

extension Box.IntegrationMappingTeams.TypeValue {
    public var description: String { rawValue }
}

extension Box.IntegrationMappingTeams.BoxItem.TypeValue {
    public var description: String { rawValue }
}

extension Box.IntegrationMappingTeams.BoxItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case folder
    }
}

extension Box.IntegrationMappingTeams {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationMapping = "integration_mapping"
    }
}

extension Box.IntegrationMappingTeams {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BoxItem: Hashable, Sendable, JSON.Coded {
        public let type: Box.IntegrationMappingTeams.BoxItem.TypeValue
        public var id: String

        public init(id: String) {
            self.id = id
            self.type = .folder
        }

        private init(type: Box.IntegrationMappingTeams.BoxItem.TypeValue, id: String) {
            self.type = type
            self.id = id
        }
    }
}

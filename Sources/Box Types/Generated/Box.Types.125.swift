public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationMapping: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.IntegrationMapping.TypeValue
        public var partnerItem: Box.IntegrationMappingPartnerItemSlack
        public var boxItem: Box.FolderMini
        public var integrationType: String?
        public var isManuallyCreated: Bool?
        public var options: Box.IntegrationMappingSlackOptions?
        public var createdBy: Box.UserIntegrationMappings?
        public var modifiedBy: Box.UserIntegrationMappings?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String,
            partnerItem: Box.IntegrationMappingPartnerItemSlack,
            boxItem: Box.FolderMini,
            integrationType: String? = nil,
            isManuallyCreated: Bool? = nil,
            options: Box.IntegrationMappingSlackOptions? = nil,
            createdBy: Box.UserIntegrationMappings? = nil,
            modifiedBy: Box.UserIntegrationMappings? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.partnerItem = partnerItem
            self.boxItem = boxItem
            self.integrationType = integrationType
            self.isManuallyCreated = isManuallyCreated
            self.options = options
            self.createdBy = createdBy
            self.modifiedBy = modifiedBy
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
            self.type = .integrationMapping
        }

        private init(
            id: String,
            type: Box.IntegrationMapping.TypeValue,
            partnerItem: Box.IntegrationMappingPartnerItemSlack,
            boxItem: Box.FolderMini,
            integrationType: String?,
            isManuallyCreated: Bool?,
            options: Box.IntegrationMappingSlackOptions?,
            createdBy: Box.UserIntegrationMappings?,
            modifiedBy: Box.UserIntegrationMappings?,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.id = id
            self.type = type
            self.partnerItem = partnerItem
            self.boxItem = boxItem
            self.integrationType = integrationType
            self.isManuallyCreated = isManuallyCreated
            self.options = options
            self.createdBy = createdBy
            self.modifiedBy = modifiedBy
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
        }
    }
}

extension Box.IntegrationMapping.TypeValue {
    public var description: String { rawValue }
}

extension Box.IntegrationMapping {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationMapping = "integration_mapping"
    }
}

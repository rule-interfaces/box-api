public import Box_Types_1
public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiSingleAgentResponseFull: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var origin: String
        public var name: String
        public var accessState: String
        public var type: String?
        public var createdBy: Box.UserBase?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedBy: Box.UserBase?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var iconReference: String?
        public var allowedEntities: [Box.AiAgentAllowedEntity]?
        public var ask: Box.AiStudioAgentAskResponse?
        public var textGen: Box.AiStudioAgentTextGenResponse?
        public var extract: Box.AiStudioAgentExtractResponse?

        public init(
            id: String,
            origin: String,
            name: String,
            accessState: String,
            type: String? = nil,
            createdBy: Box.UserBase? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedBy: Box.UserBase? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            iconReference: String? = nil,
            allowedEntities: [Box.AiAgentAllowedEntity]? = nil,
            ask: Box.AiStudioAgentAskResponse? = nil,
            textGen: Box.AiStudioAgentTextGenResponse? = nil,
            extract: Box.AiStudioAgentExtractResponse? = nil
        ) {
            self.id = id
            self.origin = origin
            self.name = name
            self.accessState = accessState
            self.type = type
            self.createdBy = createdBy
            self.createdAt = createdAt
            self.modifiedBy = modifiedBy
            self.modifiedAt = modifiedAt
            self.iconReference = iconReference
            self.allowedEntities = allowedEntities
            self.ask = ask
            self.textGen = textGen
            self.extract = extract
        }
    }
}

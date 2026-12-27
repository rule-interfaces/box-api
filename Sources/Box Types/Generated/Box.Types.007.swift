public import Box_Types_1
public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SkillCardsMetadata: Hashable, Sendable, JSON.Coded {
        @Named("$canEdit")
        public var canEdit: Bool?
        @Named("$id")
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("$parent")
        public var parent: String?
        @Named("$scope")
        public var scope: String?
        @Named("$template")
        public var template: String?
        @Named("$type")
        public var type: String?
        @Named("$typeVersion")
        public var typeVersion: Int64?
        @Named("$version")
        public var version: Int64?
        public var cards: [Box.SkillCard]?

        public init(
            canEdit: Bool? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            parent: String? = nil,
            scope: String? = nil,
            template: String? = nil,
            type: String? = nil,
            typeVersion: Int64? = nil,
            version: Int64? = nil,
            cards: [Box.SkillCard]? = nil
        ) {
            self.canEdit = canEdit
            self.id = id
            self.parent = parent
            self.scope = scope
            self.template = template
            self.type = type
            self.typeVersion = typeVersion
            self.version = version
            self.cards = cards
        }
    }
}

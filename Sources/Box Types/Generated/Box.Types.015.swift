public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetadataFull: Hashable, Sendable, JSON.Coded {
        @Named("$parent")
        public var parent: String?
        @Named("$template")
        public var template: String?
        @Named("$scope")
        public var scope: String?
        @Named("$version")
        public var version: Int64?
        @Named("$canEdit")
        public var canEdit: Bool?
        @Named("$id")
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("$type")
        public var type: String?
        @Named("$typeVersion")
        public var typeVersion: Int64?
        @Rest
        public var additional: [String: JSON]

        public init(
            parent: String? = nil,
            template: String? = nil,
            scope: String? = nil,
            version: Int64? = nil,
            canEdit: Bool? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            type: String? = nil,
            typeVersion: Int64? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.parent = parent
            self.template = template
            self.scope = scope
            self.version = version
            self.canEdit = canEdit
            self.id = id
            self.type = type
            self.typeVersion = typeVersion
            self.additional = additional
        }
    }
}

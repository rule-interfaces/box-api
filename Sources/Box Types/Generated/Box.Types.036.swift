import Coder_Macros
public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetadataCascadePolicy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.MetadataCascadePolicy.TypeValue
        public var ownerEnterprise: Box.MetadataCascadePolicy.OwnerEnterprise?
        public var parent: Box.MetadataCascadePolicy.Parent?
        public var scope: String?
        @Named("templateKey")
        public var templateKey: String?

        public init(id: String, ownerEnterprise: Box.MetadataCascadePolicy.OwnerEnterprise? = nil, parent: Box.MetadataCascadePolicy.Parent? = nil, scope: String? = nil, templateKey: String? = nil) {
            self.id = id
            self.ownerEnterprise = ownerEnterprise
            self.parent = parent
            self.scope = scope
            self.templateKey = templateKey
            self.type = .metadataCascadePolicy
        }

        private init(
            id: String,
            type: Box.MetadataCascadePolicy.TypeValue,
            ownerEnterprise: Box.MetadataCascadePolicy.OwnerEnterprise?,
            parent: Box.MetadataCascadePolicy.Parent?,
            scope: String?,
            templateKey: String?
        ) {
            self.id = id
            self.type = type
            self.ownerEnterprise = ownerEnterprise
            self.parent = parent
            self.scope = scope
            self.templateKey = templateKey
        }
    }
}

extension Box.MetadataCascadePolicy.TypeValue {
    public var description: String { rawValue }
}

extension Box.MetadataCascadePolicy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case metadataCascadePolicy = "metadata_cascade_policy"
    }
}

extension Box.MetadataCascadePolicy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OwnerEnterprise: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var id: String?

        public init(type: String? = nil, id: String? = nil) {
            self.type = type
            self.id = id
        }
    }
}

extension Box.MetadataCascadePolicy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parent: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var id: String?

        public init(type: String? = nil, id: String? = nil) {
            self.type = type
            self.id = id
        }
    }
}

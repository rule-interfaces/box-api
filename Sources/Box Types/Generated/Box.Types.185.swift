public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetentionPolicyMini: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.RetentionPolicyMini.TypeValue
        public var policyName: String?
        public var retentionLength: String?
        public var dispositionAction: Box.RetentionPolicyMini.DispositionAction?
        public var maxExtensionLength: Box.RetentionPolicyMaxExtensionLengthResponse?

        public init(
            id: String,
            policyName: String? = nil,
            retentionLength: String? = nil,
            dispositionAction: Box.RetentionPolicyMini.DispositionAction? = nil,
            maxExtensionLength: Box.RetentionPolicyMaxExtensionLengthResponse? = nil
        ) {
            self.id = id
            self.policyName = policyName
            self.retentionLength = retentionLength
            self.dispositionAction = dispositionAction
            self.maxExtensionLength = maxExtensionLength
            self.type = .retentionPolicy
        }

        private init(
            id: String,
            type: Box.RetentionPolicyMini.TypeValue,
            policyName: String?,
            retentionLength: String?,
            dispositionAction: Box.RetentionPolicyMini.DispositionAction?,
            maxExtensionLength: Box.RetentionPolicyMaxExtensionLengthResponse?
        ) {
            self.id = id
            self.type = type
            self.policyName = policyName
            self.retentionLength = retentionLength
            self.dispositionAction = dispositionAction
            self.maxExtensionLength = maxExtensionLength
        }
    }
}

extension Box.RetentionPolicyMini.TypeValue {
    public var description: String { rawValue }
}

extension Box.RetentionPolicyMini.DispositionAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "permanently_delete": .permanentlyDelete
            case "remove_retention": .removeRetention
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .permanentlyDelete: "permanently_delete"
        case .removeRetention: "remove_retention"
        case .other(let value): value
        }
    }
}

extension Box.RetentionPolicyMini {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case retentionPolicy = "retention_policy"
    }
}

extension Box.RetentionPolicyMini {
    public enum DispositionAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case permanentlyDelete
        case removeRetention
        case other(String)
    }
}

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

extension BoxContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RetentionPolicies: RetentionPolicies.Interface, Sendable {
        public protocol Interface {
            var assignments: BoxContracts2.RetentionPolicies.Assignments { get }
            func get(_ query: BoxContracts2.RetentionPolicies.Request.GetQuery) async throws(Box.Failure) -> Box.RetentionPolicies
            func create(_ request: BoxContracts2.RetentionPolicies.Request.Create) async throws(Box.Failure) -> Box.RetentionPolicy
            func get(retentionPolicyId: String, _ query: BoxContracts2.RetentionPolicies.Request.GetRetentionPolicyIdQuery) async throws(Box.Failure) -> Box.RetentionPolicy
            func update(retentionPolicyId: String, _ request: BoxContracts2.RetentionPolicies.Request.Update) async throws(Box.Failure) -> Box.RetentionPolicy
            func delete(retentionPolicyId: String) async throws(Box.Failure)
        }
    }
}

extension BoxContracts2.RetentionPolicies: HTTP.Interface {}

extension BoxContracts2.RetentionPolicies.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/retention_policies"
        HTTP.Query.form(BoxContracts2.RetentionPolicies.Request.GetQuery.self)
    }
}

extension BoxContracts2.RetentionPolicies.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2.0/retention_policies"
        HTTP.Body.json(BoxContracts2.RetentionPolicies.Request.Create.self)
    }
}

extension BoxContracts2.RetentionPolicies.GetRetentionPolicyId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/retention_policies"
        \.retentionPolicyId
        HTTP.Query.form(BoxContracts2.RetentionPolicies.Request.GetRetentionPolicyIdQuery.self)
    }
}

extension BoxContracts2.RetentionPolicies.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2.0/retention_policies"
        \.retentionPolicyId
        HTTP.Body.json(BoxContracts2.RetentionPolicies.Request.Update.self)
    }
}

extension BoxContracts2.RetentionPolicies.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2.0/retention_policies"
        \.retentionPolicyId
    }
}

extension BoxContracts2.RetentionPolicies {
    public enum Request {}
}

extension BoxContracts2.RetentionPolicies.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var policyName: String?
        public var policyType: BoxContracts2.RetentionPolicies.Request.GetQuery.PolicyType?
        public var createdByUserId: String?
        public var fields: Box.Joined<String>?
        public var limit: Int64?
        public var marker: String?

        public init(
            policyName: String? = nil,
            policyType: BoxContracts2.RetentionPolicies.Request.GetQuery.PolicyType? = nil,
            createdByUserId: String? = nil,
            fields: Box.Joined<String>? = nil,
            limit: Int64? = nil,
            marker: String? = nil
        ) {
            self.policyName = policyName
            self.policyType = policyType
            self.createdByUserId = createdByUserId
            self.fields = fields
            self.limit = limit
            self.marker = marker
        }
    }
}

extension BoxContracts2.RetentionPolicies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var policyName: String
        public var policyType: BoxContracts2.RetentionPolicies.Request.Create.PolicyType
        public var dispositionAction: BoxContracts2.RetentionPolicies.Request.Create.DispositionAction
        public var description: String?
        public var retentionLength: BoxContracts2.RetentionPolicies.Request.Create.RetentionLength?
        public var retentionType: BoxContracts2.RetentionPolicies.Request.Create.RetentionType?
        public var canOwnerExtendRetention: Bool?
        public var maxExtensionLength: Box.RetentionPolicyMaxExtensionLengthRequest?
        public var areOwnersNotified: Bool?
        public var customNotificationRecipients: [Box.UserMini]?

        public init(
            policyName: String,
            policyType: BoxContracts2.RetentionPolicies.Request.Create.PolicyType,
            dispositionAction: BoxContracts2.RetentionPolicies.Request.Create.DispositionAction,
            description: String? = nil,
            retentionLength: BoxContracts2.RetentionPolicies.Request.Create.RetentionLength? = nil,
            retentionType: BoxContracts2.RetentionPolicies.Request.Create.RetentionType? = nil,
            canOwnerExtendRetention: Bool? = nil,
            maxExtensionLength: Box.RetentionPolicyMaxExtensionLengthRequest? = nil,
            areOwnersNotified: Bool? = nil,
            customNotificationRecipients: [Box.UserMini]? = nil
        ) {
            self.policyName = policyName
            self.policyType = policyType
            self.dispositionAction = dispositionAction
            self.description = description
            self.retentionLength = retentionLength
            self.retentionType = retentionType
            self.canOwnerExtendRetention = canOwnerExtendRetention
            self.maxExtensionLength = maxExtensionLength
            self.areOwnersNotified = areOwnersNotified
            self.customNotificationRecipients = customNotificationRecipients
        }
    }
}

extension BoxContracts2.RetentionPolicies.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetRetentionPolicyIdQuery: Hashable, Sendable, Form.Coded {
        public var fields: Box.Joined<String>?

        public init(fields: Box.Joined<String>? = nil) {
            self.fields = fields
        }
    }
}

extension BoxContracts2.RetentionPolicies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var policyName: String?
        public var description: String?
        public var dispositionAction: BoxContracts2.RetentionPolicies.Request.Update.DispositionAction?
        public var retentionType: String?
        public var retentionLength: BoxContracts2.RetentionPolicies.Request.Update.RetentionLength?
        public var status: String?
        public var canOwnerExtendRetention: Bool?
        public var maxExtensionLength: Box.RetentionPolicyMaxExtensionLengthRequest?
        public var areOwnersNotified: Bool?
        public var customNotificationRecipients: [Box.UserBase]?

        public init(
            policyName: String? = nil,
            description: String? = nil,
            dispositionAction: BoxContracts2.RetentionPolicies.Request.Update.DispositionAction? = nil,
            retentionType: String? = nil,
            retentionLength: BoxContracts2.RetentionPolicies.Request.Update.RetentionLength? = nil,
            status: String? = nil,
            canOwnerExtendRetention: Bool? = nil,
            maxExtensionLength: Box.RetentionPolicyMaxExtensionLengthRequest? = nil,
            areOwnersNotified: Bool? = nil,
            customNotificationRecipients: [Box.UserBase]? = nil
        ) {
            self.policyName = policyName
            self.description = description
            self.dispositionAction = dispositionAction
            self.retentionType = retentionType
            self.retentionLength = retentionLength
            self.status = status
            self.canOwnerExtendRetention = canOwnerExtendRetention
            self.maxExtensionLength = maxExtensionLength
            self.areOwnersNotified = areOwnersNotified
            self.customNotificationRecipients = customNotificationRecipients
        }
    }
}

extension BoxContracts2.RetentionPolicies.Request.GetQuery.PolicyType {
    public var description: String { rawValue }
}

extension BoxContracts2.RetentionPolicies.Request.GetQuery {
    public enum PolicyType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case finite
        case indefinite
    }
}

extension BoxContracts2.RetentionPolicies.Request.Create.PolicyType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "finite": .finite
            case "indefinite": .indefinite
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .finite: "finite"
        case .indefinite: "indefinite"
        case .other(let value): value
        }
    }
}

extension BoxContracts2.RetentionPolicies.Request.Create.DispositionAction {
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

extension BoxContracts2.RetentionPolicies.Request.Create.RetentionLength {
    public static var coder: Box.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension BoxContracts2.RetentionPolicies.Request.Create.RetentionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "modifiable": .modifiable
            case "non_modifiable": .nonModifiable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .modifiable: "modifiable"
        case .nonModifiable: "non_modifiable"
        case .other(let value): value
        }
    }
}

extension BoxContracts2.RetentionPolicies.Request.Create {
    public enum PolicyType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case finite
        case indefinite
        case other(String)
    }
}

extension BoxContracts2.RetentionPolicies.Request.Create {
    public enum DispositionAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case permanentlyDelete
        case removeRetention
        case other(String)
    }
}

extension BoxContracts2.RetentionPolicies.Request.Create {
    public enum RetentionLength: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension BoxContracts2.RetentionPolicies.Request.Create {
    public enum RetentionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case modifiable
        case nonModifiable
        case other(String)
    }
}

extension BoxContracts2.RetentionPolicies.Request.Update.DispositionAction.Choice {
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

extension BoxContracts2.RetentionPolicies.Request.Update.DispositionAction {
    public static var coder: Box.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("permanently_delete"), .string("remove_retention")].contains(json) {
                    return .choice(try BoxContracts2.RetentionPolicies.Request.Update.DispositionAction.Choice.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try BoxContracts2.RetentionPolicies.Request.Update.DispositionAction.Choice.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension BoxContracts2.RetentionPolicies.Request.Update.DispositionAction {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case permanentlyDelete
        case removeRetention
        case other(String)
    }
}

extension BoxContracts2.RetentionPolicies.Request.Update.RetentionLength {
    public static var coder: Box.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension BoxContracts2.RetentionPolicies.Request.Update {
    public enum DispositionAction: Hashable, Sendable, JSON.Coded {
        indirect case choice(BoxContracts2.RetentionPolicies.Request.Update.DispositionAction.Choice)
        indirect case text(String)
        case other(JSON)
    }
}

extension BoxContracts2.RetentionPolicies.Request.Update {
    public enum RetentionLength: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

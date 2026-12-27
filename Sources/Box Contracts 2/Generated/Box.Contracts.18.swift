public import Box_Types
public import Box_Types_1
public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension BoxContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct LegalHoldPolicies: LegalHoldPolicies.Interface, Sendable {
        public protocol Interface {
            func get(_ query: BoxContracts2.LegalHoldPolicies.Request.GetQuery) async throws(Box.Failure) -> Box.LegalHoldPolicies
            func create(_ request: BoxContracts2.LegalHoldPolicies.Request.Create) async throws(Box.Failure) -> Box.LegalHoldPolicy
            func get(legalHoldPolicyId: String) async throws(Box.Failure) -> Box.LegalHoldPolicy
            func update(legalHoldPolicyId: String, _ request: BoxContracts2.LegalHoldPolicies.Request.Update) async throws(Box.Failure) -> Box.LegalHoldPolicy
            func delete(legalHoldPolicyId: String) async throws(Box.Failure)
        }
    }
}

extension BoxContracts2.LegalHoldPolicies: HTTP.Interface {}

extension BoxContracts2.LegalHoldPolicies.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/legal_hold_policies"
        HTTP.Query.form(BoxContracts2.LegalHoldPolicies.Request.GetQuery.self)
    }
}

extension BoxContracts2.LegalHoldPolicies.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2.0/legal_hold_policies"
        HTTP.Body.json(BoxContracts2.LegalHoldPolicies.Request.Create.self)
    }
}

extension BoxContracts2.LegalHoldPolicies.GetLegalHoldPolicyId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/legal_hold_policies"
        \.legalHoldPolicyId
    }
}

extension BoxContracts2.LegalHoldPolicies.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2.0/legal_hold_policies"
        \.legalHoldPolicyId
        HTTP.Body.json(BoxContracts2.LegalHoldPolicies.Request.Update.self)
    }
}

extension BoxContracts2.LegalHoldPolicies.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2.0/legal_hold_policies"
        \.legalHoldPolicyId
    }
}

extension BoxContracts2.LegalHoldPolicies {
    public enum Request {}
}

extension BoxContracts2.LegalHoldPolicies.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var policyName: String?
        public var fields: Box.Joined<String>?
        public var marker: String?
        public var limit: Int64?

        public init(policyName: String? = nil, fields: Box.Joined<String>? = nil, marker: String? = nil, limit: Int64? = nil) {
            self.policyName = policyName
            self.fields = fields
            self.marker = marker
            self.limit = limit
        }
    }
}

extension BoxContracts2.LegalHoldPolicies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var policyName: String
        public var description: String?
        public var filterStartedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var filterEndedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var isOngoing: Bool?

        public init(
            policyName: String,
            description: String? = nil,
            filterStartedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            filterEndedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            isOngoing: Bool? = nil
        ) {
            self.policyName = policyName
            self.description = description
            self.filterStartedAt = filterStartedAt
            self.filterEndedAt = filterEndedAt
            self.isOngoing = isOngoing
        }
    }
}

extension BoxContracts2.LegalHoldPolicies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var policyName: String?
        public var description: String?
        public var releaseNotes: String?

        public init(policyName: String? = nil, description: String? = nil, releaseNotes: String? = nil) {
            self.policyName = policyName
            self.description = description
            self.releaseNotes = releaseNotes
        }
    }
}

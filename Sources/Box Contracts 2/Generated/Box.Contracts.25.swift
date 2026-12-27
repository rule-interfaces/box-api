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
    public struct ShieldInformationBarriers: ShieldInformationBarriers.Interface, Sendable {
        public protocol Interface {
            var changeStatus: BoxContracts2.ShieldInformationBarriers.ChangeStatus { get }
            func get(shieldInformationBarrierId: String) async throws(Box.Failure) -> Box.ShieldInformationBarrier
            func get(_ query: BoxContracts2.ShieldInformationBarriers.Request.GetQuery) async throws(Box.Failure) -> Box.ShieldInformationBarriers
            func create(_ request: BoxContracts2.ShieldInformationBarriers.Request.Create) async throws(Box.Failure) -> Box.ShieldInformationBarrier
        }
    }
}

extension BoxContracts2.ShieldInformationBarriers: HTTP.Interface {}

extension BoxContracts2.ShieldInformationBarriers.GetShieldInformationBarrierId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/shield_information_barriers"
        \.shieldInformationBarrierId
    }
}

extension BoxContracts2.ShieldInformationBarriers.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/shield_information_barriers"
        HTTP.Query.form(BoxContracts2.ShieldInformationBarriers.Request.GetQuery.self)
    }
}

extension BoxContracts2.ShieldInformationBarriers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2.0/shield_information_barriers"
        HTTP.Body.json(BoxContracts2.ShieldInformationBarriers.Request.Create.self)
    }
}

extension BoxContracts2.ShieldInformationBarriers {
    public enum Request {}
}

extension BoxContracts2.ShieldInformationBarriers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var marker: String?
        public var limit: Int64?

        public init(marker: String? = nil, limit: Int64? = nil) {
            self.marker = marker
            self.limit = limit
        }
    }
}

extension BoxContracts2.ShieldInformationBarriers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var enterprise: Box.EnterpriseBase

        public init(enterprise: Box.EnterpriseBase) {
            self.enterprise = enterprise
        }
    }
}

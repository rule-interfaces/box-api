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
    public struct ShieldInformationBarrierReports: ShieldInformationBarrierReports.Interface, Sendable {
        public protocol Interface {
            func get(_ query: BoxContracts2.ShieldInformationBarrierReports.Request.GetQuery) async throws(Box.Failure) -> Box.ShieldInformationBarrierReports
            func create(_ request: BoxContracts2.ShieldInformationBarrierReports.Request.Create) async throws(Box.Failure) -> Box.ShieldInformationBarrierReport
            func get(shieldInformationBarrierReportId: String) async throws(Box.Failure) -> Box.ShieldInformationBarrierReport
        }
    }
}

extension BoxContracts2.ShieldInformationBarrierReports: HTTP.Interface {}

extension BoxContracts2.ShieldInformationBarrierReports.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/shield_information_barrier_reports"
        HTTP.Query.form(BoxContracts2.ShieldInformationBarrierReports.Request.GetQuery.self)
    }
}

extension BoxContracts2.ShieldInformationBarrierReports.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2.0/shield_information_barrier_reports"
        HTTP.Body.json(BoxContracts2.ShieldInformationBarrierReports.Request.Create.self)
    }
}

extension BoxContracts2.ShieldInformationBarrierReports.GetShieldInformationBarrierReportId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/shield_information_barrier_reports"
        \.shieldInformationBarrierReportId
    }
}

extension BoxContracts2.ShieldInformationBarrierReports {
    public enum Request {}
}

extension BoxContracts2.ShieldInformationBarrierReports.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var shieldInformationBarrierId: String
        public var marker: String?
        public var limit: Int64?

        public init(shieldInformationBarrierId: String, marker: String? = nil, limit: Int64? = nil) {
            self.shieldInformationBarrierId = shieldInformationBarrierId
            self.marker = marker
            self.limit = limit
        }
    }
}

extension BoxContracts2.ShieldInformationBarrierReports.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var shieldInformationBarrier: Box.ShieldInformationBarrierBase?

        public init(shieldInformationBarrier: Box.ShieldInformationBarrierBase? = nil) {
            self.shieldInformationBarrier = shieldInformationBarrier
        }
    }
}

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
import JSON

extension BoxContracts2.Enterprises {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DevicePinners: DevicePinners.Interface, Sendable {
        public protocol Interface {
            func get(enterpriseId: String, _ query: BoxContracts2.Enterprises.DevicePinners.Request.GetQuery) async throws(Box.Failure) -> Box.DevicePinners
        }
    }
}

extension BoxContracts2.Enterprises.DevicePinners: HTTP.Interface {}

extension BoxContracts2.Enterprises.DevicePinners.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/enterprises"
        \.enterpriseId
        "device_pinners"
        HTTP.Query.form(BoxContracts2.Enterprises.DevicePinners.Request.GetQuery.self)
    }
}

extension BoxContracts2.Enterprises.DevicePinners {
    public enum Request {}
}

extension BoxContracts2.Enterprises.DevicePinners.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var marker: String?
        public var limit: Int64?
        public var direction: BoxContracts2.Enterprises.DevicePinners.Request.GetQuery.Direction?

        public init(marker: String? = nil, limit: Int64? = nil, direction: BoxContracts2.Enterprises.DevicePinners.Request.GetQuery.Direction? = nil) {
            self.marker = marker
            self.limit = limit
            self.direction = direction
        }
    }
}

extension BoxContracts2.Enterprises.DevicePinners.Request.GetQuery.Direction {
    public var description: String { rawValue }
}

extension BoxContracts2.Enterprises.DevicePinners.Request.GetQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc = "ASC"
        case desc = "DESC"
    }
}

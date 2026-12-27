public import Box_Types
public import Box_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension BoxContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DevicePinners: DevicePinners.Interface, Sendable {
        public protocol Interface {
            func get(devicePinnerId: String) async throws(Box.Failure) -> Box.DevicePinner
            func delete(devicePinnerId: String) async throws(Box.Failure)
        }
    }
}

extension BoxContracts2.DevicePinners: HTTP.Interface {}

extension BoxContracts2.DevicePinners.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/device_pinners"
        \.devicePinnerId
    }
}

extension BoxContracts2.DevicePinners.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2.0/device_pinners"
        \.devicePinnerId
    }
}

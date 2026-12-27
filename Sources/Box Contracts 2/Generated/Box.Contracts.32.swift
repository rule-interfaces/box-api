public import HTTP
public import HTTP_Router_Interface
public import Interface

extension BoxContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Enterprises: Enterprises.Interface, Sendable {
        public protocol Interface {
            var devicePinners: BoxContracts2.Enterprises.DevicePinners { get }
        }
    }
}

extension BoxContracts2.Enterprises: HTTP.Interface {}

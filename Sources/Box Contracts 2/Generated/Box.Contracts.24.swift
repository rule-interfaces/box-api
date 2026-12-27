public import Box_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension BoxContracts2.ShieldInformationBarriers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ChangeStatus: ChangeStatus.Interface, Sendable {
        public protocol Interface {
            func create(_ request: BoxContracts2.ShieldInformationBarriers.ChangeStatus.Request.Create) async throws(Box.Failure) -> Box.ShieldInformationBarrier
        }
    }
}

extension BoxContracts2.ShieldInformationBarriers.ChangeStatus: HTTP.Interface {}

extension BoxContracts2.ShieldInformationBarriers.ChangeStatus.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2.0/shield_information_barriers/change_status"
        HTTP.Body.json(BoxContracts2.ShieldInformationBarriers.ChangeStatus.Request.Create.self)
    }
}

extension BoxContracts2.ShieldInformationBarriers.ChangeStatus {
    public enum Request {}
}

extension BoxContracts2.ShieldInformationBarriers.ChangeStatus.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var status: BoxContracts2.ShieldInformationBarriers.ChangeStatus.Request.Create.Status

        public init(id: String, status: BoxContracts2.ShieldInformationBarriers.ChangeStatus.Request.Create.Status) {
            self.id = id
            self.status = status
        }
    }
}

extension BoxContracts2.ShieldInformationBarriers.ChangeStatus.Request.Create.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension BoxContracts2.ShieldInformationBarriers.ChangeStatus.Request.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case disabled
        case other(String)
    }
}

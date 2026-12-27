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
    public struct ShieldInformationBarrierSegments: ShieldInformationBarrierSegments.Interface, Sendable {
        public protocol Interface {
            func get(shieldInformationBarrierSegmentId: String) async throws(Box.Failure) -> Box.ShieldInformationBarrierSegment
            func update(
                shieldInformationBarrierSegmentId: String,
                _ request: BoxContracts2.ShieldInformationBarrierSegments.Request.Update
            ) async throws(Box.Failure) -> Box.ShieldInformationBarrierSegment
            func delete(shieldInformationBarrierSegmentId: String) async throws(Box.Failure)
            func get(_ query: BoxContracts2.ShieldInformationBarrierSegments.Request.GetQuery) async throws(Box.Failure) -> Box.ShieldInformationBarrierSegments
            func create(_ request: BoxContracts2.ShieldInformationBarrierSegments.Request.Create) async throws(Box.Failure) -> Box.ShieldInformationBarrierSegment
        }
    }
}

extension BoxContracts2.ShieldInformationBarrierSegments: HTTP.Interface {}

extension BoxContracts2.ShieldInformationBarrierSegments.GetShieldInformationBarrierSegmentId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/shield_information_barrier_segments"
        \.shieldInformationBarrierSegmentId
    }
}

extension BoxContracts2.ShieldInformationBarrierSegments.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2.0/shield_information_barrier_segments"
        \.shieldInformationBarrierSegmentId
        HTTP.Body.json(BoxContracts2.ShieldInformationBarrierSegments.Request.Update.self)
    }
}

extension BoxContracts2.ShieldInformationBarrierSegments.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2.0/shield_information_barrier_segments"
        \.shieldInformationBarrierSegmentId
    }
}

extension BoxContracts2.ShieldInformationBarrierSegments.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/shield_information_barrier_segments"
        HTTP.Query.form(BoxContracts2.ShieldInformationBarrierSegments.Request.GetQuery.self)
    }
}

extension BoxContracts2.ShieldInformationBarrierSegments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2.0/shield_information_barrier_segments"
        HTTP.Body.json(BoxContracts2.ShieldInformationBarrierSegments.Request.Create.self)
    }
}

extension BoxContracts2.ShieldInformationBarrierSegments {
    public enum Request {}
}

extension BoxContracts2.ShieldInformationBarrierSegments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var description: String?

        public init(name: String? = nil, description: String? = nil) {
            self.name = name
            self.description = description
        }
    }
}

extension BoxContracts2.ShieldInformationBarrierSegments.Request {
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

extension BoxContracts2.ShieldInformationBarrierSegments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var shieldInformationBarrier: Box.ShieldInformationBarrierBase
        public var name: String
        public var description: String?

        public init(shieldInformationBarrier: Box.ShieldInformationBarrierBase, name: String, description: String? = nil) {
            self.shieldInformationBarrier = shieldInformationBarrier
            self.name = name
            self.description = description
        }
    }
}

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
    public struct ShieldInformationBarrierSegmentRestrictions: ShieldInformationBarrierSegmentRestrictions.Interface, Sendable {
        public protocol Interface {
            func get(shieldInformationBarrierSegmentRestrictionId: String) async throws(Box.Failure) -> Box.ShieldInformationBarrierSegmentRestriction
            func delete(shieldInformationBarrierSegmentRestrictionId: String) async throws(Box.Failure)
            func get(_ query: BoxContracts2.ShieldInformationBarrierSegmentRestrictions.Request.GetQuery) async throws(Box.Failure) -> Box.ShieldInformationBarrierSegmentRestrictions
            func create(_ request: BoxContracts2.ShieldInformationBarrierSegmentRestrictions.Request.Create) async throws(Box.Failure) -> Box.ShieldInformationBarrierSegmentRestriction
        }
    }
}

extension BoxContracts2.ShieldInformationBarrierSegmentRestrictions: HTTP.Interface {}

extension BoxContracts2.ShieldInformationBarrierSegmentRestrictions.GetShieldInformationBarrierSegmentRestrictionId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/shield_information_barrier_segment_restrictions"
        \.shieldInformationBarrierSegmentRestrictionId
    }
}

extension BoxContracts2.ShieldInformationBarrierSegmentRestrictions.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2.0/shield_information_barrier_segment_restrictions"
        \.shieldInformationBarrierSegmentRestrictionId
    }
}

extension BoxContracts2.ShieldInformationBarrierSegmentRestrictions.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/shield_information_barrier_segment_restrictions"
        HTTP.Query.form(BoxContracts2.ShieldInformationBarrierSegmentRestrictions.Request.GetQuery.self)
    }
}

extension BoxContracts2.ShieldInformationBarrierSegmentRestrictions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2.0/shield_information_barrier_segment_restrictions"
        HTTP.Body.json(BoxContracts2.ShieldInformationBarrierSegmentRestrictions.Request.Create.self)
    }
}

extension BoxContracts2.ShieldInformationBarrierSegmentRestrictions {
    public enum Request {}
}

extension BoxContracts2.ShieldInformationBarrierSegmentRestrictions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var shieldInformationBarrierSegmentId: String
        public var marker: String?
        public var limit: Int64?

        public init(shieldInformationBarrierSegmentId: String, marker: String? = nil, limit: Int64? = nil) {
            self.shieldInformationBarrierSegmentId = shieldInformationBarrierSegmentId
            self.marker = marker
            self.limit = limit
        }
    }
}

extension BoxContracts2.ShieldInformationBarrierSegmentRestrictions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public let type: BoxContracts2.ShieldInformationBarrierSegmentRestrictions.Request.Create.TypeValue
        public var shieldInformationBarrierSegment: BoxContracts2.ShieldInformationBarrierSegmentRestrictions.Request.Create.ShieldInformationBarrierSegment
        public var restrictedSegment: BoxContracts2.ShieldInformationBarrierSegmentRestrictions.Request.Create.RestrictedSegment
        public var shieldInformationBarrier: Box.ShieldInformationBarrierBase?

        public init(
            shieldInformationBarrierSegment: BoxContracts2.ShieldInformationBarrierSegmentRestrictions.Request.Create.ShieldInformationBarrierSegment,
            restrictedSegment: BoxContracts2.ShieldInformationBarrierSegmentRestrictions.Request.Create.RestrictedSegment,
            shieldInformationBarrier: Box.ShieldInformationBarrierBase? = nil
        ) {
            self.shieldInformationBarrierSegment = shieldInformationBarrierSegment
            self.restrictedSegment = restrictedSegment
            self.shieldInformationBarrier = shieldInformationBarrier
            self.type = .shieldInformationBarrierSegmentRestriction
        }

        private init(
            type: BoxContracts2.ShieldInformationBarrierSegmentRestrictions.Request.Create.TypeValue,
            shieldInformationBarrierSegment: BoxContracts2.ShieldInformationBarrierSegmentRestrictions.Request.Create.ShieldInformationBarrierSegment,
            restrictedSegment: BoxContracts2.ShieldInformationBarrierSegmentRestrictions.Request.Create.RestrictedSegment,
            shieldInformationBarrier: Box.ShieldInformationBarrierBase?
        ) {
            self.type = type
            self.shieldInformationBarrierSegment = shieldInformationBarrierSegment
            self.restrictedSegment = restrictedSegment
            self.shieldInformationBarrier = shieldInformationBarrier
        }
    }
}

extension BoxContracts2.ShieldInformationBarrierSegmentRestrictions.Request.Create.TypeValue {
    public var description: String { rawValue }
}

extension BoxContracts2.ShieldInformationBarrierSegmentRestrictions.Request.Create {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case shieldInformationBarrierSegmentRestriction = "shield_information_barrier_segment_restriction"
    }
}

extension BoxContracts2.ShieldInformationBarrierSegmentRestrictions.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShieldInformationBarrierSegment: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: String?

        public init(id: String? = nil, type: String? = nil) {
            self.id = id
            self.type = type
        }
    }
}

extension BoxContracts2.ShieldInformationBarrierSegmentRestrictions.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RestrictedSegment: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: String?

        public init(id: String? = nil, type: String? = nil) {
            self.id = id
            self.type = type
        }
    }
}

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
    public struct ShieldInformationBarrierSegmentMembers: ShieldInformationBarrierSegmentMembers.Interface, Sendable {
        public protocol Interface {
            func get(shieldInformationBarrierSegmentMemberId: String) async throws(Box.Failure) -> Box.ShieldInformationBarrierSegmentMember
            func delete(shieldInformationBarrierSegmentMemberId: String) async throws(Box.Failure)
            func get(_ query: BoxContracts2.ShieldInformationBarrierSegmentMembers.Request.GetQuery) async throws(Box.Failure) -> Box.ShieldInformationBarrierSegmentMembers
            func create(_ request: BoxContracts2.ShieldInformationBarrierSegmentMembers.Request.Create) async throws(Box.Failure) -> Box.ShieldInformationBarrierSegmentMember
        }
    }
}

extension BoxContracts2.ShieldInformationBarrierSegmentMembers: HTTP.Interface {}

extension BoxContracts2.ShieldInformationBarrierSegmentMembers.GetShieldInformationBarrierSegmentMemberId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/shield_information_barrier_segment_members"
        \.shieldInformationBarrierSegmentMemberId
    }
}

extension BoxContracts2.ShieldInformationBarrierSegmentMembers.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2.0/shield_information_barrier_segment_members"
        \.shieldInformationBarrierSegmentMemberId
    }
}

extension BoxContracts2.ShieldInformationBarrierSegmentMembers.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/shield_information_barrier_segment_members"
        HTTP.Query.form(BoxContracts2.ShieldInformationBarrierSegmentMembers.Request.GetQuery.self)
    }
}

extension BoxContracts2.ShieldInformationBarrierSegmentMembers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2.0/shield_information_barrier_segment_members"
        HTTP.Body.json(BoxContracts2.ShieldInformationBarrierSegmentMembers.Request.Create.self)
    }
}

extension BoxContracts2.ShieldInformationBarrierSegmentMembers {
    public enum Request {}
}

extension BoxContracts2.ShieldInformationBarrierSegmentMembers.Request {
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

extension BoxContracts2.ShieldInformationBarrierSegmentMembers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var shieldInformationBarrierSegment: BoxContracts2.ShieldInformationBarrierSegmentMembers.Request.Create.ShieldInformationBarrierSegment
        public var user: Box.UserBase
        public var type: String?
        public var shieldInformationBarrier: Box.ShieldInformationBarrierBase?

        public init(
            shieldInformationBarrierSegment: BoxContracts2.ShieldInformationBarrierSegmentMembers.Request.Create.ShieldInformationBarrierSegment,
            user: Box.UserBase,
            type: String? = nil,
            shieldInformationBarrier: Box.ShieldInformationBarrierBase? = nil
        ) {
            self.shieldInformationBarrierSegment = shieldInformationBarrierSegment
            self.user = user
            self.type = type
            self.shieldInformationBarrier = shieldInformationBarrier
        }
    }
}

extension BoxContracts2.ShieldInformationBarrierSegmentMembers.Request.Create {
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

public import Box_Contracts_2
public import Box_Types
public import Box_Types_1
public import Coder
import Form_IETF_RFC_3339
public import IETF_RFC_3339

extension Box.Path {
    public struct Events: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path {
    public var events: Box.Path.Events { .init(contract: contract) }
}

extension Box.Path.Events {
    public func get(
        streamType: BoxContracts2.Events.Request.GetQuery.StreamType? = nil,
        streamPosition: String? = nil,
        limit: Int64? = nil,
        eventType: Box.Joined<BoxContracts2.Events.Request.GetQuery.EventType>? = nil,
        createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Box.Failure) -> Box.Events {
        try await self.contract.events.get(
            BoxContracts2.Events.Request.GetQuery(streamType: streamType, streamPosition: streamPosition, limit: limit, eventType: eventType, createdAfter: createdAfter, createdBefore: createdBefore)
        )
    }

    public func options() async throws(Box.Failure) -> Box.RealtimeServers { try await self.contract.events.options() }
}

import Box_Contracts_1
public import Box_Types
public import Box_Types_1
public import Coder
public import IETF_RFC_9562

extension Box.Path {
    public struct MetadataTemplates: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path {
    public var metadataTemplates: Box.Path.MetadataTemplates { .init(contract: contract) }
}

extension Box.Path.MetadataTemplates {
    public func get(metadataInstanceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, marker: String? = nil, limit: Int64? = nil) async throws(Box.Failure) -> Box.MetadataTemplates {
        try await self.contract.metadataTemplates.get(BoxContracts1.MetadataTemplates.Request.GetQuery(metadataInstanceId: metadataInstanceId, marker: marker, limit: limit))
    }
}

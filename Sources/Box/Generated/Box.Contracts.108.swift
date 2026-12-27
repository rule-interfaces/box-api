import Box_Contracts_1
public import Box_Types
public import Form

extension Box.Path.Folder {
    public struct Collaborations: Sendable {
        package let contract: BoxContracts.API
        package let folderId: String
    }
}

extension Box.Path.Folder {
    public var collaborations: Box.Path.Folder.Collaborations { .init(contract: contract, folderId: folderId) }
}

extension Box.Path.Folder.Collaborations {
    public func get(fields: Box.Joined<String>? = nil, limit: Int64? = nil, marker: String? = nil) async throws(Box.Failure) -> Box.Collaborations {
        try await self.contract.folders.collaborations.get(folderId: self.folderId, BoxContracts1.Folders.Collaborations.Request.GetQuery(fields: fields, limit: limit, marker: marker))
    }
}

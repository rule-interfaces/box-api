public import Box_Contracts_1
public import Form

extension Box.Path {
    public struct Folder: Sendable {
        package let contract: BoxContracts.API
        package let folderId: String
    }
}

extension Box.Path {
    public func folder(_ folderId: String) -> Box.Path.Folder { .init(contract: contract, folderId: folderId) }
}

extension Box.Path.Folder {
    public func getSharedLink() async throws(Box.Failure) -> Box.FolderFull { try await self.contract.folders.getSharedLink(folderId: self.folderId) }

    public func updateSharedLink(sharedLink: BoxContracts1.Folders.Request.UpdateSharedLink.SharedLink? = nil) async throws(Box.Failure) -> Box.FolderFull {
        try await self.contract.folders.updateSharedLink(folderId: self.folderId, BoxContracts1.Folders.Request.UpdateSharedLink(sharedLink: sharedLink))
    }

    public func get(
        fields: Box.Joined<String>? = nil,
        sort: BoxContracts1.Folders.Request.GetQuery.Sort? = nil,
        direction: BoxContracts1.Folders.Request.GetQuery.Direction? = nil,
        offset: Int64? = nil,
        limit: Int64? = nil,
        ifNoneMatch: String? = nil,
        boxapi: String? = nil
    ) async throws(Box.Failure) -> Box.FolderFull {
        try await self.contract.folders.get(
            folderId: self.folderId,
            BoxContracts1.Folders.Request.GetQuery(fields: fields, sort: sort, direction: direction, offset: offset, limit: limit),
            BoxContracts1.Folders.Request.GetHeaders(ifNoneMatch: ifNoneMatch, boxapi: boxapi)
        )
    }

    public func restore(fields: Box.Joined<String>? = nil, name: String? = nil, parent: BoxContracts1.Folders.Request.Restore.Parent? = nil) async throws(Box.Failure) -> Box.TrashFolderRestored {
        try await self.contract.folders.restore(folderId: self.folderId, BoxContracts1.Folders.Request.RestoreQuery(fields: fields), BoxContracts1.Folders.Request.Restore(name: name, parent: parent))
    }

    public func update(
        fields: Box.Joined<String>? = nil,
        name: String? = nil,
        description: String? = nil,
        syncState: BoxContracts1.Folders.Request.Update.SyncState? = nil,
        canNonOwnersInvite: Bool? = nil,
        parent: BoxContracts1.Folders.Request.Update.Parent? = nil,
        sharedLink: BoxContracts1.Folders.Request.Update.SharedLink? = nil,
        folderUploadEmail: BoxContracts1.Folders.Request.Update.FolderUploadEmail? = nil,
        tags: [String]? = nil,
        isCollaborationRestrictedToEnterprise: Bool? = nil,
        collections: [BoxContracts1.Folders.Request.Update.Collections]? = nil,
        canNonOwnersViewCollaborators: Bool? = nil,
        ifMatch: String? = nil
    ) async throws(Box.Failure) -> Box.FolderFull {
        try await self.contract.folders.update(
            folderId: self.folderId,
            BoxContracts1.Folders.Request.UpdateQuery(fields: fields),
            BoxContracts1.Folders.Request.UpdateHeaders(ifMatch: ifMatch),
            BoxContracts1.Folders.Request.Update(
                name: name,
                description: description,
                syncState: syncState,
                canNonOwnersInvite: canNonOwnersInvite,
                parent: parent,
                sharedLink: sharedLink,
                folderUploadEmail: folderUploadEmail,
                tags: tags,
                isCollaborationRestrictedToEnterprise: isCollaborationRestrictedToEnterprise,
                collections: collections,
                canNonOwnersViewCollaborators: canNonOwnersViewCollaborators
            )
        )
    }

    public func delete(recursive: Bool? = nil, ifMatch: String? = nil) async throws(Box.Failure) {
        try await self.contract.folders.delete(folderId: self.folderId, BoxContracts1.Folders.Request.DeleteQuery(recursive: recursive), BoxContracts1.Folders.Request.DeleteHeaders(ifMatch: ifMatch))
    }

    public func copy(parent: BoxContracts1.Folders.Request.Copy.Parent, fields: Box.Joined<String>? = nil, name: String? = nil) async throws(Box.Failure) -> Box.FolderFull {
        try await self.contract.folders.copy(folderId: self.folderId, BoxContracts1.Folders.Request.CopyQuery(fields: fields), BoxContracts1.Folders.Request.Copy(parent: parent, name: name))
    }
}

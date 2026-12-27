public import Box_Contracts_1
public import Box_Types
public import Box_Types_1

extension Box.Path {
    public struct FolderLocks: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path {
    public var folderLocks: Box.Path.FolderLocks { .init(contract: contract) }
}

extension Box.Path.FolderLocks {
    public func get(folderId: String) async throws(Box.Failure) -> Box.FolderLocks { try await self.contract.folderLocks.get(BoxContracts1.FolderLocks.Request.GetQuery(folderId: folderId)) }

    public func create(
        folder: BoxContracts1.FolderLocks.Request.Create.Folder,
        lockedOperations: BoxContracts1.FolderLocks.Request.Create.LockedOperations? = nil
    ) async throws(Box.Failure) -> Box.FolderLock {
        try await self.contract.folderLocks.create(BoxContracts1.FolderLocks.Request.Create(folder: folder, lockedOperations: lockedOperations))
    }
}

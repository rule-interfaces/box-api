import Box_Contracts_1
public import Box_Types

extension Box.Path {
    public struct FolderLock: Sendable {
        package let contract: BoxContracts.API
        package let folderLockId: String
    }
}

extension Box.Path {
    public func folderLock(_ folderLockId: String) -> Box.Path.FolderLock { .init(contract: contract, folderLockId: folderLockId) }
}

extension Box.Path.FolderLock {
    public func delete() async throws(Box.Failure) { try await self.contract.folderLocks.delete(folderLockId: self.folderLockId) }
}

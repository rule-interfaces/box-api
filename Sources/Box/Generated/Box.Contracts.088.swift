import Box_Contracts_1
public import Box_Types
public import Box_Types_1
public import Form

extension Box.Path.File {
    public struct Trash: Sendable {
        package let contract: BoxContracts.API
        package let fileId: String
    }
}

extension Box.Path.File {
    public var trash: Box.Path.File.Trash { .init(contract: contract, fileId: fileId) }
}

extension Box.Path.File.Trash {
    public func get(fields: Box.Joined<String>? = nil) async throws(Box.Failure) -> Box.TrashFile {
        try await self.contract.files.trash.get(fileId: self.fileId, BoxContracts1.Files.Trash.Request.GetQuery(fields: fields))
    }

    public func delete() async throws(Box.Failure) { try await self.contract.files.trash.delete(fileId: self.fileId) }
}

public import Box_Contracts_1
public import Box_Types
public import Box_Types_1
public import HTTP
public import HTTP_Router_Reply

extension Box.Path.Folder {
    public struct Watermark: Sendable {
        package let contract: BoxContracts.API
        package let folderId: String
    }
}

extension Box.Path.Folder {
    public var watermark: Box.Path.Folder.Watermark { .init(contract: contract, folderId: folderId) }
}

extension Box.Path.Folder.Watermark {
    public func get() async throws(Box.Failure) -> Box.Watermark { try await self.contract.folders.watermark.get(folderId: self.folderId) }

    public func update(watermark: BoxContracts1.Folders.Watermark.Request.Update.Watermark) async throws(Box.Failure) -> Box.Watermark {
        try await self.contract.folders.watermark.update(folderId: self.folderId, BoxContracts1.Folders.Watermark.Request.Update(watermark: watermark)).body
    }

    public func delete() async throws(Box.Failure) { try await self.contract.folders.watermark.delete(folderId: self.folderId) }

    public func updateReply(watermark: BoxContracts1.Folders.Watermark.Request.Update.Watermark) async throws(Box.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Box.Watermark> {
        try await self.contract.folders.watermark.update(folderId: self.folderId, BoxContracts1.Folders.Watermark.Request.Update(watermark: watermark))
    }
}

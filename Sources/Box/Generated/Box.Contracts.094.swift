public import Box_Contracts_1
public import Box_Types
public import Box_Types_1
public import HTTP
public import HTTP_Router_Reply

extension Box.Path.File {
    public struct Watermark: Sendable {
        package let contract: BoxContracts.API
        package let fileId: String
    }
}

extension Box.Path.File {
    public var watermark: Box.Path.File.Watermark { .init(contract: contract, fileId: fileId) }
}

extension Box.Path.File.Watermark {
    public func get() async throws(Box.Failure) -> Box.Watermark { try await self.contract.files.watermark.get(fileId: self.fileId) }

    public func update(watermark: BoxContracts1.Files.Watermark.Request.Update.Watermark) async throws(Box.Failure) -> Box.Watermark {
        try await self.contract.files.watermark.update(fileId: self.fileId, BoxContracts1.Files.Watermark.Request.Update(watermark: watermark)).body
    }

    public func delete() async throws(Box.Failure) { try await self.contract.files.watermark.delete(fileId: self.fileId) }

    public func updateReply(watermark: BoxContracts1.Files.Watermark.Request.Update.Watermark) async throws(Box.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Box.Watermark> {
        try await self.contract.files.watermark.update(fileId: self.fileId, BoxContracts1.Files.Watermark.Request.Update(watermark: watermark))
    }
}

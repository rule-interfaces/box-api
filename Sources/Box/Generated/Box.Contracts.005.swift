import Box_Contracts_1
public import Box_Types
public import Box_Types_1

extension Box.Path.Files {
    public struct UploadSessions: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path.Files {
    public var uploadSessions: Box.Path.Files.UploadSessions { .init(contract: contract) }
}

extension Box.Path.Files.UploadSessions {
    public func create(folderId: String, fileSize: Int64, fileName: String) async throws(Box.Failure) -> Box.UploadSession {
        try await self.contract.files.uploadSessions.create(BoxContracts1.Files.UploadSessions.Request.Create(folderId: folderId, fileSize: fileSize, fileName: fileName))
    }
}

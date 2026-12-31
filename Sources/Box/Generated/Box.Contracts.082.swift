public import Box_Contracts_1
public import Coder
public import Form
import Form_IETF_RFC_3339
public import IETF_RFC_3339

extension Box.Path {
    public struct File: Sendable {
        package let contract: BoxContracts.API
        package let fileId: String
    }
}

extension Box.Path {
    public func file(_ fileId: String) -> Box.Path.File { .init(contract: contract, fileId: fileId) }
}

extension Box.Path.File {
    public func getSharedLink() async throws(Box.Failure) -> Box.FileFull { try await self.contract.files.getSharedLink(fileId: self.fileId) }

    public func updateSharedLink(sharedLink: BoxContracts1.Files.Request.UpdateSharedLink.SharedLink? = nil) async throws(Box.Failure) -> Box.FileFull {
        try await self.contract.files.updateSharedLink(fileId: self.fileId, BoxContracts1.Files.Request.UpdateSharedLink(sharedLink: sharedLink))
    }

    public func get(fields: Box.Joined<String>? = nil, ifNoneMatch: String? = nil, boxapi: String? = nil, xRepHints: String? = nil) async throws(Box.Failure) -> Box.FileFull {
        try await self.contract.files.get(
            fileId: self.fileId,
            BoxContracts1.Files.Request.GetQuery(fields: fields),
            BoxContracts1.Files.Request.GetHeaders(ifNoneMatch: ifNoneMatch, boxapi: boxapi, xRepHints: xRepHints)
        )
    }

    public func restore(fields: Box.Joined<String>? = nil, name: String? = nil, parent: BoxContracts1.Files.Request.Restore.Parent? = nil) async throws(Box.Failure) -> Box.TrashFileRestored {
        try await self.contract.files.restore(fileId: self.fileId, BoxContracts1.Files.Request.RestoreQuery(fields: fields), BoxContracts1.Files.Request.Restore(name: name, parent: parent))
    }

    public func update(
        fields: Box.Joined<String>? = nil,
        name: String? = nil,
        description: String? = nil,
        parent: BoxContracts1.Files.Request.Update.Parent? = nil,
        sharedLink: BoxContracts1.Files.Request.Update.SharedLink? = nil,
        lock: BoxContracts1.Files.Request.Update.Lock? = nil,
        dispositionAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        permissions: BoxContracts1.Files.Request.Update.Permissions? = nil,
        collections: [BoxContracts1.Files.Request.Update.Collections]? = nil,
        tags: [String]? = nil,
        ifMatch: String? = nil
    ) async throws(Box.Failure) -> Box.FileFull {
        try await self.contract.files.update(
            fileId: self.fileId,
            BoxContracts1.Files.Request.UpdateQuery(fields: fields),
            BoxContracts1.Files.Request.UpdateHeaders(ifMatch: ifMatch),
            BoxContracts1.Files.Request.Update(
                name: name,
                description: description,
                parent: parent,
                sharedLink: sharedLink,
                lock: lock,
                dispositionAt: dispositionAt,
                permissions: permissions,
                collections: collections,
                tags: tags
            )
        )
    }

    public func delete(ifMatch: String? = nil) async throws(Box.Failure) { try await self.contract.files.delete(fileId: self.fileId, BoxContracts1.Files.Request.DeleteHeaders(ifMatch: ifMatch)) }

    public func uploadSessions(fileSize: Int64, fileName: String? = nil) async throws(Box.Failure) -> Box.UploadSession {
        try await self.contract.files.uploadSessionsFileId(fileId: self.fileId, BoxContracts1.Files.Request.UploadSessionsFileId(fileSize: fileSize, fileName: fileName))
    }

    public func copy(parent: BoxContracts1.Files.Request.Copy.Parent, fields: Box.Joined<String>? = nil, name: String? = nil, version: String? = nil) async throws(Box.Failure) -> Box.FileFull {
        try await self.contract.files.copy(fileId: self.fileId, BoxContracts1.Files.Request.CopyQuery(fields: fields), BoxContracts1.Files.Request.Copy(parent: parent, name: name, version: version))
    }
}

public import Box_Contracts_1
public import Coder
public import IETF_RFC_3339

extension Box.Path {
    public struct FileRequest: Sendable {
        package let contract: BoxContracts.API
        package let fileRequestId: String
    }
}

extension Box.Path {
    public func fileRequest(_ fileRequestId: String) -> Box.Path.FileRequest { .init(contract: contract, fileRequestId: fileRequestId) }
}

extension Box.Path.FileRequest {
    public func get() async throws(Box.Failure) -> Box.FileRequest { try await self.contract.fileRequests.get(fileRequestId: self.fileRequestId) }

    public func update(
        title: String? = nil,
        description: String? = nil,
        status: BoxContracts1.FileRequests.Request.Update.Status? = nil,
        isEmailRequired: Bool? = nil,
        isDescriptionRequired: Bool? = nil,
        expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        ifMatch: String? = nil
    ) async throws(Box.Failure) -> Box.FileRequest {
        try await self.contract.fileRequests.update(
            fileRequestId: self.fileRequestId,
            BoxContracts1.FileRequests.Request.UpdateHeaders(ifMatch: ifMatch),
            BoxContracts1.FileRequests.Request.Update(
                title: title,
                description: description,
                status: status,
                isEmailRequired: isEmailRequired,
                isDescriptionRequired: isDescriptionRequired,
                expiresAt: expiresAt
            )
        )
    }

    public func delete() async throws(Box.Failure) { try await self.contract.fileRequests.delete(fileRequestId: self.fileRequestId) }

    public func copy(
        folder: BoxContracts1.FileRequests.Request.Copy.Folder,
        title: String? = nil,
        description: String? = nil,
        status: BoxContracts1.FileRequests.Request.Copy.Status? = nil,
        isEmailRequired: Bool? = nil,
        isDescriptionRequired: Bool? = nil,
        expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Box.Failure) -> Box.FileRequest {
        try await self.contract.fileRequests.copy(
            fileRequestId: self.fileRequestId,
            BoxContracts1.FileRequests.Request.Copy(
                folder: folder,
                title: title,
                description: description,
                status: status,
                isEmailRequired: isEmailRequired,
                isDescriptionRequired: isDescriptionRequired,
                expiresAt: expiresAt
            )
        )
    }
}

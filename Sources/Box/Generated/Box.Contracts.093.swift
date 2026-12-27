import Box_Contracts_1
public import Box_Types

extension Box.Path.File {
    public struct Tasks: Sendable {
        package let contract: BoxContracts.API
        package let fileId: String
    }
}

extension Box.Path.File {
    public var tasks: Box.Path.File.Tasks { .init(contract: contract, fileId: fileId) }
}

extension Box.Path.File.Tasks {
    public func list() async throws(Box.Failure) -> Box.Tasks { try await self.contract.files.tasks.list(fileId: self.fileId) }
}

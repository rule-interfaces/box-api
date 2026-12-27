public import Box_Contracts_2
public import Box_Types
public import Box_Types_1

extension Box.Path {
    public struct Workflow: Sendable {
        package let contract: BoxContracts.API
        package let workflowId: String
    }
}

extension Box.Path {
    public func workflow(_ workflowId: String) -> Box.Path.Workflow { .init(contract: contract, workflowId: workflowId) }
}

extension Box.Path.Workflow {
    public func start(
        flow: BoxContracts2.Workflows.Request.Start.Flow,
        files: [BoxContracts2.Workflows.Request.Start.Files],
        folder: BoxContracts2.Workflows.Request.Start.Folder,
        type: String? = nil,
        outcomes: [Box.Outcome]? = nil
    ) async throws(Box.Failure) {
        try await self.contract.workflows.start(workflowId: self.workflowId, BoxContracts2.Workflows.Request.Start(flow: flow, files: files, folder: folder, type: type, outcomes: outcomes))
    }
}

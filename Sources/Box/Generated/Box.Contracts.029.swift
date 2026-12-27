public import Box_Contracts_1
public import Box_Types
public import Coder
public import IETF_RFC_3339

extension Box.Path {
    public struct Tasks: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path {
    public var tasks: Box.Path.Tasks { .init(contract: contract) }
}

extension Box.Path.Tasks {
    public func create(
        item: BoxContracts1.Tasks.Request.Create.Item,
        action: BoxContracts1.Tasks.Request.Create.Action? = nil,
        message: String? = nil,
        dueAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        completionRule: BoxContracts1.Tasks.Request.Create.CompletionRule? = nil
    ) async throws(Box.Failure) -> Box.Task {
        try await self.contract.tasks.create(BoxContracts1.Tasks.Request.Create(item: item, action: action, message: message, dueAt: dueAt, completionRule: completionRule))
    }
}

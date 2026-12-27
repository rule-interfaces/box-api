public import Box_Contracts_1
public import Box_Types
public import Coder
public import IETF_RFC_3339

extension Box.Path {
    public struct Task: Sendable {
        package let contract: BoxContracts.API
        package let taskId: String
    }
}

extension Box.Path {
    public func task(_ taskId: String) -> Box.Path.Task { .init(contract: contract, taskId: taskId) }
}

extension Box.Path.Task {
    public func get() async throws(Box.Failure) -> Box.Task { try await self.contract.tasks.get(taskId: self.taskId) }

    public func update(
        action: BoxContracts1.Tasks.Request.Update.Action? = nil,
        message: String? = nil,
        dueAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        completionRule: BoxContracts1.Tasks.Request.Update.CompletionRule? = nil
    ) async throws(Box.Failure) -> Box.Task {
        try await self.contract.tasks.update(taskId: self.taskId, BoxContracts1.Tasks.Request.Update(action: action, message: message, dueAt: dueAt, completionRule: completionRule))
    }

    public func delete() async throws(Box.Failure) { try await self.contract.tasks.delete(taskId: self.taskId) }
}

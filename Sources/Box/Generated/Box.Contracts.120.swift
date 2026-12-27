import Box_Contracts_1
public import Box_Types

extension Box.Path.Task {
    public struct Assignments: Sendable {
        package let contract: BoxContracts.API
        package let taskId: String
    }
}

extension Box.Path.Task {
    public var assignments: Box.Path.Task.Assignments { .init(contract: contract, taskId: taskId) }
}

extension Box.Path.Task.Assignments {
    public func list() async throws(Box.Failure) -> Box.TaskAssignments { try await self.contract.tasks.assignments.list(taskId: self.taskId) }
}

public import Box_Contracts_1
public import Box_Types
public import Box_Types_1

extension Box.Path {
    public struct TaskAssignments: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path {
    public var taskAssignments: Box.Path.TaskAssignments { .init(contract: contract) }
}

extension Box.Path.TaskAssignments {
    public func create(task: BoxContracts1.TaskAssignments.Request.Create.Task, assignTo: BoxContracts1.TaskAssignments.Request.Create.AssignTo) async throws(Box.Failure) -> Box.TaskAssignment {
        try await self.contract.taskAssignments.create(BoxContracts1.TaskAssignments.Request.Create(task: task, assignTo: assignTo))
    }
}

public import Box_Contracts_1
public import Box_Types
public import Box_Types_1

extension Box.Path {
    public struct TaskAssignment: Sendable {
        package let contract: BoxContracts.API
        package let taskAssignmentId: String
    }
}

extension Box.Path {
    public func taskAssignment(_ taskAssignmentId: String) -> Box.Path.TaskAssignment { .init(contract: contract, taskAssignmentId: taskAssignmentId) }
}

extension Box.Path.TaskAssignment {
    public func get() async throws(Box.Failure) -> Box.TaskAssignment { try await self.contract.taskAssignments.get(taskAssignmentId: self.taskAssignmentId) }

    public func update(message: String? = nil, resolutionState: BoxContracts1.TaskAssignments.Request.Update.ResolutionState? = nil) async throws(Box.Failure) -> Box.TaskAssignment {
        try await self.contract.taskAssignments.update(taskAssignmentId: self.taskAssignmentId, BoxContracts1.TaskAssignments.Request.Update(message: message, resolutionState: resolutionState))
    }

    public func delete() async throws(Box.Failure) { try await self.contract.taskAssignments.delete(taskAssignmentId: self.taskAssignmentId) }
}

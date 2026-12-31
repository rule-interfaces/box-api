public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Outcome: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var collaborators: Box.CollaboratorVariable?
        public var completionRule: Box.CompletionRuleVariable?
        public var fileCollaboratorRole: Box.RoleVariable?
        public var taskCollaborators: Box.CollaboratorVariable?
        public var role: Box.RoleVariable?

        public init(
            id: String,
            collaborators: Box.CollaboratorVariable? = nil,
            completionRule: Box.CompletionRuleVariable? = nil,
            fileCollaboratorRole: Box.RoleVariable? = nil,
            taskCollaborators: Box.CollaboratorVariable? = nil,
            role: Box.RoleVariable? = nil
        ) {
            self.id = id
            self.collaborators = collaborators
            self.completionRule = completionRule
            self.fileCollaboratorRole = fileCollaboratorRole
            self.taskCollaborators = taskCollaborators
            self.role = role
        }
    }
}

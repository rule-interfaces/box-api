public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Workflow: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: String?
        public var name: String?
        public var description: String?
        public var isEnabled: Bool?
        public var flows: [Box.Workflow.Flows]?

        public init(id: String? = nil, type: String? = nil, name: String? = nil, description: String? = nil, isEnabled: Bool? = nil, flows: [Box.Workflow.Flows]? = nil) {
            self.id = id
            self.type = type
            self.name = name
            self.description = description
            self.isEnabled = isEnabled
            self.flows = flows
        }
    }
}

extension Box.Workflow.Flows.Trigger.Scope {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var id: String?

        public init(type: String? = nil, id: String? = nil) {
            self.type = type
            self.id = id
        }
    }
}

extension Box.Workflow.Flows.Trigger {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Scope: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var ref: String?
        public var object: Box.Workflow.Flows.Trigger.Scope.Object?

        public init(type: String? = nil, ref: String? = nil, object: Box.Workflow.Flows.Trigger.Scope.Object? = nil) {
            self.type = type
            self.ref = ref
            self.object = object
        }
    }
}

extension Box.Workflow.Flows.Outcomes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IfRejected: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: String?
        public var name: String?
        public var actionType: String?

        public init(id: String? = nil, type: String? = nil, name: String? = nil, actionType: String? = nil) {
            self.id = id
            self.type = type
            self.name = name
            self.actionType = actionType
        }
    }
}

extension Box.Workflow.Flows.CreatedBy.TypeValue {
    public var description: String { rawValue }
}

extension Box.Workflow.Flows.CreatedBy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Box.Workflow.Flows {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Trigger: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var triggerType: String?
        public var scope: [Box.Workflow.Flows.Trigger.Scope]?

        public init(type: String? = nil, triggerType: String? = nil, scope: [Box.Workflow.Flows.Trigger.Scope]? = nil) {
            self.type = type
            self.triggerType = triggerType
            self.scope = scope
        }
    }
}

extension Box.Workflow.Flows {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Outcomes: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: String?
        public var name: String?
        public var actionType: String?
        public var ifRejected: [Box.Workflow.Flows.Outcomes.IfRejected]?

        public init(id: String? = nil, type: String? = nil, name: String? = nil, actionType: String? = nil, ifRejected: [Box.Workflow.Flows.Outcomes.IfRejected]? = nil) {
            self.id = id
            self.type = type
            self.name = name
            self.actionType = actionType
            self.ifRejected = ifRejected
        }
    }
}

extension Box.Workflow.Flows {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatedBy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.Workflow.Flows.CreatedBy.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .user
        }

        private init(id: String, type: Box.Workflow.Flows.CreatedBy.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Box.Workflow {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Flows: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: String?
        public var trigger: Box.Workflow.Flows.Trigger?
        public var outcomes: [Box.Workflow.Flows.Outcomes]?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdBy: Box.Workflow.Flows.CreatedBy?

        public init(
            id: String? = nil,
            type: String? = nil,
            trigger: Box.Workflow.Flows.Trigger? = nil,
            outcomes: [Box.Workflow.Flows.Outcomes]? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBy: Box.Workflow.Flows.CreatedBy? = nil
        ) {
            self.id = id
            self.type = type
            self.trigger = trigger
            self.outcomes = outcomes
            self.createdAt = createdAt
            self.createdBy = createdBy
        }
    }
}

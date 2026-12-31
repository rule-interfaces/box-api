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

extension Box.Workflow.Flows.Outcomes.ActionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "add_metadata": .addMetadata
            case "assign_task": .assignTask
            case "copy_file": .copyFile
            case "copy_folder": .copyFolder
            case "create_folder": .createFolder
            case "delete_file": .deleteFile
            case "delete_folder": .deleteFolder
            case "lock_file": .lockFile
            case "move_file": .moveFile
            case "move_folder": .moveFolder
            case "remove_watermark_file": .removeWatermarkFile
            case "rename_folder": .renameFolder
            case "restore_folder": .restoreFolder
            case "share_file": .shareFile
            case "share_folder": .shareFolder
            case "unlock_file": .unlockFile
            case "upload_file": .uploadFile
            case "wait_for_task": .waitForTask
            case "watermark_file": .watermarkFile
            case "go_back_to_step": .goBackToStep
            case "apply_file_classification": .applyFileClassification
            case "apply_folder_classification": .applyFolderClassification
            case "send_notification": .sendNotification
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .addMetadata: "add_metadata"
        case .assignTask: "assign_task"
        case .copyFile: "copy_file"
        case .copyFolder: "copy_folder"
        case .createFolder: "create_folder"
        case .deleteFile: "delete_file"
        case .deleteFolder: "delete_folder"
        case .lockFile: "lock_file"
        case .moveFile: "move_file"
        case .moveFolder: "move_folder"
        case .removeWatermarkFile: "remove_watermark_file"
        case .renameFolder: "rename_folder"
        case .restoreFolder: "restore_folder"
        case .shareFile: "share_file"
        case .shareFolder: "share_folder"
        case .unlockFile: "unlock_file"
        case .uploadFile: "upload_file"
        case .waitForTask: "wait_for_task"
        case .watermarkFile: "watermark_file"
        case .goBackToStep: "go_back_to_step"
        case .applyFileClassification: "apply_file_classification"
        case .applyFolderClassification: "apply_folder_classification"
        case .sendNotification: "send_notification"
        case .other(let value): value
        }
    }
}

extension Box.Workflow.Flows.Outcomes.IfRejected.ActionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "add_metadata": .addMetadata
            case "assign_task": .assignTask
            case "copy_file": .copyFile
            case "copy_folder": .copyFolder
            case "create_folder": .createFolder
            case "delete_file": .deleteFile
            case "delete_folder": .deleteFolder
            case "lock_file": .lockFile
            case "move_file": .moveFile
            case "move_folder": .moveFolder
            case "remove_watermark_file": .removeWatermarkFile
            case "rename_folder": .renameFolder
            case "restore_folder": .restoreFolder
            case "share_file": .shareFile
            case "share_folder": .shareFolder
            case "unlock_file": .unlockFile
            case "upload_file": .uploadFile
            case "wait_for_task": .waitForTask
            case "watermark_file": .watermarkFile
            case "go_back_to_step": .goBackToStep
            case "apply_file_classification": .applyFileClassification
            case "apply_folder_classification": .applyFolderClassification
            case "send_notification": .sendNotification
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .addMetadata: "add_metadata"
        case .assignTask: "assign_task"
        case .copyFile: "copy_file"
        case .copyFolder: "copy_folder"
        case .createFolder: "create_folder"
        case .deleteFile: "delete_file"
        case .deleteFolder: "delete_folder"
        case .lockFile: "lock_file"
        case .moveFile: "move_file"
        case .moveFolder: "move_folder"
        case .removeWatermarkFile: "remove_watermark_file"
        case .renameFolder: "rename_folder"
        case .restoreFolder: "restore_folder"
        case .shareFile: "share_file"
        case .shareFolder: "share_folder"
        case .unlockFile: "unlock_file"
        case .uploadFile: "upload_file"
        case .waitForTask: "wait_for_task"
        case .watermarkFile: "watermark_file"
        case .goBackToStep: "go_back_to_step"
        case .applyFileClassification: "apply_file_classification"
        case .applyFolderClassification: "apply_folder_classification"
        case .sendNotification: "send_notification"
        case .other(let value): value
        }
    }
}

extension Box.Workflow.Flows.Outcomes.IfRejected {
    public enum ActionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case addMetadata
        case assignTask
        case copyFile
        case copyFolder
        case createFolder
        case deleteFile
        case deleteFolder
        case lockFile
        case moveFile
        case moveFolder
        case removeWatermarkFile
        case renameFolder
        case restoreFolder
        case shareFile
        case shareFolder
        case unlockFile
        case uploadFile
        case waitForTask
        case watermarkFile
        case goBackToStep
        case applyFileClassification
        case applyFolderClassification
        case sendNotification
        case other(String)
    }
}

extension Box.Workflow.Flows.Outcomes {
    public enum ActionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case addMetadata
        case assignTask
        case copyFile
        case copyFolder
        case createFolder
        case deleteFile
        case deleteFolder
        case lockFile
        case moveFile
        case moveFolder
        case removeWatermarkFile
        case renameFolder
        case restoreFolder
        case shareFile
        case shareFolder
        case unlockFile
        case uploadFile
        case waitForTask
        case watermarkFile
        case goBackToStep
        case applyFileClassification
        case applyFolderClassification
        case sendNotification
        case other(String)
    }
}

extension Box.Workflow.Flows.Outcomes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IfRejected: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: String?
        public var name: String?
        public var actionType: Box.Workflow.Flows.Outcomes.IfRejected.ActionType?

        public init(id: String? = nil, type: String? = nil, name: String? = nil, actionType: Box.Workflow.Flows.Outcomes.IfRejected.ActionType? = nil) {
            self.id = id
            self.type = type
            self.name = name
            self.actionType = actionType
        }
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
        public var actionType: Box.Workflow.Flows.Outcomes.ActionType?
        public var ifRejected: [Box.Workflow.Flows.Outcomes.IfRejected]?

        public init(
            id: String? = nil,
            type: String? = nil,
            name: String? = nil,
            actionType: Box.Workflow.Flows.Outcomes.ActionType? = nil,
            ifRejected: [Box.Workflow.Flows.Outcomes.IfRejected]? = nil
        ) {
            self.id = id
            self.type = type
            self.name = name
            self.actionType = actionType
            self.ifRejected = ifRejected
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
        public var createdBy: Box.UserBase?

        public init(
            id: String? = nil,
            type: String? = nil,
            trigger: Box.Workflow.Flows.Trigger? = nil,
            outcomes: [Box.Workflow.Flows.Outcomes]? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBy: Box.UserBase? = nil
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

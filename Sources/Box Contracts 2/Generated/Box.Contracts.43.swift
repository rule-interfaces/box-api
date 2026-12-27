public import Box_Types
public import Box_Types_1
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension BoxContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Workflows: Workflows.Interface, Sendable {
        public protocol Interface {
            func get(_ query: BoxContracts2.Workflows.Request.GetQuery) async throws(Box.Failure) -> Box.Workflows
            func start(workflowId: String, _ request: BoxContracts2.Workflows.Request.Start) async throws(Box.Failure)
        }
    }
}

extension BoxContracts2.Workflows: HTTP.Interface {}

extension BoxContracts2.Workflows.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/workflows"
        HTTP.Query.form(BoxContracts2.Workflows.Request.GetQuery.self)
    }
}

extension BoxContracts2.Workflows.Start: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2.0/workflows"
        \.workflowId
        "start"
        HTTP.Body.json(BoxContracts2.Workflows.Request.Start.self)
    }
}

extension BoxContracts2.Workflows {
    public enum Request {}
}

extension BoxContracts2.Workflows.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var folderId: String
        public var triggerType: String?
        public var limit: Int64?
        public var marker: String?

        public init(folderId: String, triggerType: String? = nil, limit: Int64? = nil, marker: String? = nil) {
            self.folderId = folderId
            self.triggerType = triggerType
            self.limit = limit
            self.marker = marker
        }
    }
}

extension BoxContracts2.Workflows.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Start: Hashable, Sendable, JSON.Coded {
        public var flow: BoxContracts2.Workflows.Request.Start.Flow
        public var files: [BoxContracts2.Workflows.Request.Start.Files]
        public var folder: BoxContracts2.Workflows.Request.Start.Folder
        public var type: String?
        public var outcomes: [Box.Outcome]?

        public init(
            flow: BoxContracts2.Workflows.Request.Start.Flow,
            files: [BoxContracts2.Workflows.Request.Start.Files],
            folder: BoxContracts2.Workflows.Request.Start.Folder,
            type: String? = nil,
            outcomes: [Box.Outcome]? = nil
        ) {
            self.flow = flow
            self.files = files
            self.folder = folder
            self.type = type
            self.outcomes = outcomes
        }
    }
}

extension BoxContracts2.Workflows.Request.Start {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Flow: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var id: String?

        public init(type: String? = nil, id: String? = nil) {
            self.type = type
            self.id = id
        }
    }
}

extension BoxContracts2.Workflows.Request.Start {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Files: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var id: String?

        public init(type: String? = nil, id: String? = nil) {
            self.type = type
            self.id = id
        }
    }
}

extension BoxContracts2.Workflows.Request.Start {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Folder: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var id: String?

        public init(type: String? = nil, id: String? = nil) {
            self.type = type
            self.id = id
        }
    }
}

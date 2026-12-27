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

extension BoxContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FolderLocks: FolderLocks.Interface, Sendable {
        public protocol Interface {
            func get(_ query: BoxContracts1.FolderLocks.Request.GetQuery) async throws(Box.Failure) -> Box.FolderLocks
            func create(_ request: BoxContracts1.FolderLocks.Request.Create) async throws(Box.Failure) -> Box.FolderLock
            func delete(folderLockId: String) async throws(Box.Failure)
        }
    }
}

extension BoxContracts1.FolderLocks: HTTP.Interface {}

extension BoxContracts1.FolderLocks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/folder_locks"
        HTTP.Query.form(BoxContracts1.FolderLocks.Request.GetQuery.self)
    }
}

extension BoxContracts1.FolderLocks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2.0/folder_locks"
        HTTP.Body.json(BoxContracts1.FolderLocks.Request.Create.self)
    }
}

extension BoxContracts1.FolderLocks.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2.0/folder_locks"
        \.folderLockId
    }
}

extension BoxContracts1.FolderLocks {
    public enum Request {}
}

extension BoxContracts1.FolderLocks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var folderId: String

        public init(folderId: String) {
            self.folderId = folderId
        }
    }
}

extension BoxContracts1.FolderLocks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var folder: BoxContracts1.FolderLocks.Request.Create.Folder
        public var lockedOperations: BoxContracts1.FolderLocks.Request.Create.LockedOperations?

        public init(folder: BoxContracts1.FolderLocks.Request.Create.Folder, lockedOperations: BoxContracts1.FolderLocks.Request.Create.LockedOperations? = nil) {
            self.folder = folder
            self.lockedOperations = lockedOperations
        }
    }
}

extension BoxContracts1.FolderLocks.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LockedOperations: Hashable, Sendable, JSON.Coded {
        public var move: Bool
        public var delete: Bool

        public init(move: Bool, delete: Bool) {
            self.move = move
            self.delete = delete
        }
    }
}

extension BoxContracts1.FolderLocks.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Folder: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String

        public init(type: String, id: String) {
            self.type = type
            self.id = id
        }
    }
}

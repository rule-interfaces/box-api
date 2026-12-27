public import Box_Types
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

extension BoxContracts1.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Folders: Folders.Interface, Sendable {
        public protocol Interface {
            func update(
                userId: String,
                folderId: String,
                _ query: BoxContracts1.Users.Folders.Request.UpdateQuery,
                _ request: BoxContracts1.Users.Folders.Request.Update
            ) async throws(Box.Failure) -> Box.FolderFull
        }
    }
}

extension BoxContracts1.Users.Folders: HTTP.Interface {}

extension BoxContracts1.Users.Folders.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2.0/users"
        \.userId
        "folders"
        \.folderId
        HTTP.Query.form(BoxContracts1.Users.Folders.Request.UpdateQuery.self)
        HTTP.Body.json(BoxContracts1.Users.Folders.Request.Update.self)
    }
}

extension BoxContracts1.Users.Folders {
    public enum Request {}
}

extension BoxContracts1.Users.Folders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var fields: Box.Joined<String>?
        public var notify: Bool?

        public init(fields: Box.Joined<String>? = nil, notify: Bool? = nil) {
            self.fields = fields
            self.notify = notify
        }
    }
}

extension BoxContracts1.Users.Folders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var ownedBy: BoxContracts1.Users.Folders.Request.Update.OwnedBy

        public init(ownedBy: BoxContracts1.Users.Folders.Request.Update.OwnedBy) {
            self.ownedBy = ownedBy
        }
    }
}

extension BoxContracts1.Users.Folders.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OwnedBy: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

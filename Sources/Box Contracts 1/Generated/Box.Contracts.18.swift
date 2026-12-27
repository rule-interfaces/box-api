public import Box_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension BoxContracts1.Folders {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AppItemAssociations: AppItemAssociations.Interface, Sendable {
        public protocol Interface {
            func get(folderId: String, _ query: BoxContracts1.Folders.AppItemAssociations.Request.GetQuery) async throws(Box.Failure) -> Box.AppItemAssociations
        }
    }
}

extension BoxContracts1.Folders.AppItemAssociations: HTTP.Interface {}

extension BoxContracts1.Folders.AppItemAssociations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/folders"
        \.folderId
        "app_item_associations"
        HTTP.Query.form(BoxContracts1.Folders.AppItemAssociations.Request.GetQuery.self)
    }
}

extension BoxContracts1.Folders.AppItemAssociations {
    public enum Request {}
}

extension BoxContracts1.Folders.AppItemAssociations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var marker: String?
        public var applicationType: String?

        public init(limit: Int64? = nil, marker: String? = nil, applicationType: String? = nil) {
            self.limit = limit
            self.marker = marker
            self.applicationType = applicationType
        }
    }
}

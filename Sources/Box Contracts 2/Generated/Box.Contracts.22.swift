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
import JSON

extension BoxContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FileVersionRetentions: FileVersionRetentions.Interface, Sendable {
        public protocol Interface {
            func get(_ query: BoxContracts2.FileVersionRetentions.Request.GetQuery) async throws(Box.Failure) -> Box.FileVersionRetentions
            func get(fileVersionRetentionId: String) async throws(Box.Failure) -> Box.FileVersionRetention
        }
    }
}

extension BoxContracts2.FileVersionRetentions: HTTP.Interface {}

extension BoxContracts2.FileVersionRetentions.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/file_version_retentions"
        HTTP.Query.form(BoxContracts2.FileVersionRetentions.Request.GetQuery.self)
    }
}

extension BoxContracts2.FileVersionRetentions.GetFileVersionRetentionId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/file_version_retentions"
        \.fileVersionRetentionId
    }
}

extension BoxContracts2.FileVersionRetentions {
    public enum Request {}
}

extension BoxContracts2.FileVersionRetentions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fileId: String?
        public var fileVersionId: String?
        public var policyId: String?
        public var dispositionAction: BoxContracts2.FileVersionRetentions.Request.GetQuery.DispositionAction?
        public var dispositionBefore: String?
        public var dispositionAfter: String?
        public var limit: Int64?
        public var marker: String?

        public init(
            fileId: String? = nil,
            fileVersionId: String? = nil,
            policyId: String? = nil,
            dispositionAction: BoxContracts2.FileVersionRetentions.Request.GetQuery.DispositionAction? = nil,
            dispositionBefore: String? = nil,
            dispositionAfter: String? = nil,
            limit: Int64? = nil,
            marker: String? = nil
        ) {
            self.fileId = fileId
            self.fileVersionId = fileVersionId
            self.policyId = policyId
            self.dispositionAction = dispositionAction
            self.dispositionBefore = dispositionBefore
            self.dispositionAfter = dispositionAfter
            self.limit = limit
            self.marker = marker
        }
    }
}

extension BoxContracts2.FileVersionRetentions.Request.GetQuery.DispositionAction {
    public var description: String { rawValue }
}

extension BoxContracts2.FileVersionRetentions.Request.GetQuery {
    public enum DispositionAction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case permanentlyDelete = "permanently_delete"
        case removeRetention = "remove_retention"
    }
}

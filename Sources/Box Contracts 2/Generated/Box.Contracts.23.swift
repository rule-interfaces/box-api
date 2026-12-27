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

extension BoxContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FileVersionLegalHolds: FileVersionLegalHolds.Interface, Sendable {
        public protocol Interface {
            func get(fileVersionLegalHoldId: String) async throws(Box.Failure) -> Box.FileVersionLegalHold
            func get(_ query: BoxContracts2.FileVersionLegalHolds.Request.GetQuery) async throws(Box.Failure) -> Box.FileVersionLegalHolds
        }
    }
}

extension BoxContracts2.FileVersionLegalHolds: HTTP.Interface {}

extension BoxContracts2.FileVersionLegalHolds.GetFileVersionLegalHoldId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/file_version_legal_holds"
        \.fileVersionLegalHoldId
    }
}

extension BoxContracts2.FileVersionLegalHolds.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/file_version_legal_holds"
        HTTP.Query.form(BoxContracts2.FileVersionLegalHolds.Request.GetQuery.self)
    }
}

extension BoxContracts2.FileVersionLegalHolds {
    public enum Request {}
}

extension BoxContracts2.FileVersionLegalHolds.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var policyId: String
        public var marker: String?
        public var limit: Int64?

        public init(policyId: String, marker: String? = nil, limit: Int64? = nil) {
            self.policyId = policyId
            self.marker = marker
            self.limit = limit
        }
    }
}

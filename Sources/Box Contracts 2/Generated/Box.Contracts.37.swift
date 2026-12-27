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
    public struct StoragePolicies: StoragePolicies.Interface, Sendable {
        public protocol Interface {
            func get(_ query: BoxContracts2.StoragePolicies.Request.GetQuery) async throws(Box.Failure) -> Box.StoragePolicies
            func get(storagePolicyId: String) async throws(Box.Failure) -> Box.StoragePolicy
        }
    }
}

extension BoxContracts2.StoragePolicies: HTTP.Interface {}

extension BoxContracts2.StoragePolicies.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/storage_policies"
        HTTP.Query.form(BoxContracts2.StoragePolicies.Request.GetQuery.self)
    }
}

extension BoxContracts2.StoragePolicies.GetStoragePolicyId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/storage_policies"
        \.storagePolicyId
    }
}

extension BoxContracts2.StoragePolicies {
    public enum Request {}
}

extension BoxContracts2.StoragePolicies.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: Box.Joined<String>?
        public var marker: String?
        public var limit: Int64?

        public init(fields: Box.Joined<String>? = nil, marker: String? = nil, limit: Int64? = nil) {
            self.fields = fields
            self.marker = marker
            self.limit = limit
        }
    }
}

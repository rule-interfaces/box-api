public import HTTP
public import HTTP_Router_Interface
public import Interface

extension BoxContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MetadataQueries: MetadataQueries.Interface, Sendable {
        public protocol Interface {
            var executeRead: BoxContracts1.MetadataQueries.ExecuteRead { get }
        }
    }
}

extension BoxContracts1.MetadataQueries: HTTP.Interface {}

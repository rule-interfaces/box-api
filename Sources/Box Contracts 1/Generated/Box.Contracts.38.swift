public import HTTP
public import HTTP_Router_Interface
public import Interface

extension BoxContracts1.MetadataTemplates {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Fields: Fields.Interface, Sendable {
        public protocol Interface {
            var options: BoxContracts1.MetadataTemplates.Fields.Options { get }
        }
    }
}

extension BoxContracts1.MetadataTemplates.Fields: HTTP.Interface {}

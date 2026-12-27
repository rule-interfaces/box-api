public import HTTP
public import HTTP_Router_Interface
public import Interface

extension BoxContracts1.Files.Metadata {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Global: Global.Interface, Sendable {
        public protocol Interface {
            var boxSkillsCards: BoxContracts1.Files.Metadata.Global.BoxSkillsCards { get }
        }
    }
}

extension BoxContracts1.Files.Metadata.Global: HTTP.Interface {}

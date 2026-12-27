public import HTTP
public import HTTP_Router_Interface
public import Interface

extension BoxContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct IntegrationMappings: IntegrationMappings.Interface, Sendable {
        public protocol Interface {
            var slack: BoxContracts2.IntegrationMappings.Slack { get }
            var teams: BoxContracts2.IntegrationMappings.Teams { get }
        }
    }
}

extension BoxContracts2.IntegrationMappings: HTTP.Interface {}

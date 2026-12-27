public import HTTP
public import HTTP_Router_Interface
public import Interface

extension BoxContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Oauth2: Oauth2.Interface, Sendable {
        public protocol Interface {
            var token: BoxContracts1.Oauth2.Token { get }
            var revoke: BoxContracts1.Oauth2.Revoke { get }
        }
    }
}

extension BoxContracts1.Oauth2: HTTP.Interface {}

public import HTTP
public import HTTP_Router_Interface
public import Interface

extension BoxContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ai: Ai.Interface, Sendable {
        public protocol Interface {
            var ask: BoxContracts2.Ai.Ask { get }
            var textGen: BoxContracts2.Ai.TextGen { get }
            var extract: BoxContracts2.Ai.Extract { get }
            var extractStructured: BoxContracts2.Ai.ExtractStructured { get }
        }
    }
}

extension BoxContracts2.Ai: HTTP.Interface {}

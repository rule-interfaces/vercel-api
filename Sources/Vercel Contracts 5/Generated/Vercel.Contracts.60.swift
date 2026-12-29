public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts5.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Observability: Observability.Interface, Sendable {
        public protocol Interface {
            var query: VercelContracts5.V2.Observability.Query { get }
            var schema: VercelContracts5.V2.Observability.Schema { get }
        }
    }
}

extension VercelContracts5.V2.Observability: HTTP.Interface {}

public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts9.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Observability: Observability.Interface, Sendable {
        public protocol Interface {
            var query: VercelContracts9.V2.Observability.Query { get }
            var schema: VercelContracts9.V2.Observability.Schema { get }
        }
    }
}

extension VercelContracts9.V2.Observability: HTTP.Interface {}

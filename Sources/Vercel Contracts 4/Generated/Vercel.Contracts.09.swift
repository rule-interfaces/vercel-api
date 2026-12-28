public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts4.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Observability: Observability.Interface, Sendable {
        public protocol Interface {
            var metrics: VercelContracts4.V1.Observability.Metrics { get }
            var manage: VercelContracts4.V1.Observability.Manage { get }
        }
    }
}

extension VercelContracts4.V1.Observability: HTTP.Interface {}

public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts1.V1.Observability {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Manage: Manage.Interface, Sendable {
        public protocol Interface {
            var configuration: VercelContracts1.V1.Observability.Manage.Configuration { get }
        }
    }
}

extension VercelContracts1.V1.Observability.Manage: HTTP.Interface {}

public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts1.V1.Observability.Manage {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Configuration: Configuration.Interface, Sendable {
        public protocol Interface {
            var projects: VercelContracts1.V1.Observability.Manage.Configuration.Projects { get }
        }
    }
}

extension VercelContracts1.V1.Observability.Manage.Configuration: HTTP.Interface {}

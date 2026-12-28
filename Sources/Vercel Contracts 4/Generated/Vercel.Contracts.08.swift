public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts4.V1.Observability.Manage {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Configuration: Configuration.Interface, Sendable {
        public protocol Interface {
            var projects: VercelContracts4.V1.Observability.Manage.Configuration.Projects { get }
        }
    }
}

extension VercelContracts4.V1.Observability.Manage.Configuration: HTTP.Interface {}

extension VercelContracts4.V1.Observability {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Manage: Manage.Interface, Sendable {
        public protocol Interface {
            var configuration: VercelContracts4.V1.Observability.Manage.Configuration { get }
        }
    }
}

extension VercelContracts4.V1.Observability.Manage: HTTP.Interface {}

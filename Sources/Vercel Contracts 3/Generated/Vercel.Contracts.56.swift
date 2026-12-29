public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts3.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Integrations: Integrations.Interface, Sendable {
        public protocol Interface {
            var gitNamespaces: VercelContracts3.V1.Integrations.GitNamespaces { get }
            var searchRepo: VercelContracts3.V1.Integrations.SearchRepo { get }
            var resources: VercelContracts3.V1.Integrations.Resources { get }
            var integration: VercelContracts3.V1.Integrations.Integration { get }
            var installations: VercelContracts3.V1.Integrations.Installations { get }
            var configurations: VercelContracts3.V1.Integrations.Configurations { get }
            var configuration: VercelContracts3.V1.Integrations.Configuration { get }
            var sso: VercelContracts3.V1.Integrations.Sso { get }
            var logDrains: VercelContracts3.V1.Integrations.LogDrains { get }
        }
    }
}

extension VercelContracts3.V1.Integrations: HTTP.Interface {}

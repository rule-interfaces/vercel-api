public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts6.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Integrations: Integrations.Interface, Sendable {
        public protocol Interface {
            var gitNamespaces: VercelContracts6.V1.Integrations.GitNamespaces { get }
            var searchRepo: VercelContracts6.V1.Integrations.SearchRepo { get }
            var resources: VercelContracts6.V1.Integrations.Resources { get }
            var integration: VercelContracts6.V1.Integrations.Integration { get }
            var installations: VercelContracts6.V1.Integrations.Installations { get }
            var configurations: VercelContracts6.V1.Integrations.Configurations { get }
            var configuration: VercelContracts6.V1.Integrations.Configuration { get }
            var sso: VercelContracts6.V1.Integrations.Sso { get }
            var logDrains: VercelContracts6.V1.Integrations.LogDrains { get }
        }
    }
}

extension VercelContracts6.V1.Integrations: HTTP.Interface {}

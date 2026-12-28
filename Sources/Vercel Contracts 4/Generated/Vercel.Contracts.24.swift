public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts4.V1.Deployments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Integrations: Integrations.Interface, Sendable {
        public protocol Interface {
            var resources: VercelContracts4.V1.Deployments.Integrations.Resources { get }
        }
    }
}

extension VercelContracts4.V1.Deployments.Integrations: HTTP.Interface {}

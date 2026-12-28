public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts4.V1.Deployments.Integrations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Resources: Resources.Interface, Sendable {
        public protocol Interface {
            var actions: VercelContracts4.V1.Deployments.Integrations.Resources.Actions { get }
        }
    }
}

extension VercelContracts4.V1.Deployments.Integrations.Resources: HTTP.Interface {}

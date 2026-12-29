public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts1.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Deployments: Deployments.Interface, Sendable {
        public protocol Interface {
            var checks: VercelContracts1.V1.Deployments.Checks { get }
            var integrations: VercelContracts1.V1.Deployments.Integrations { get }
            var featureFlags: VercelContracts1.V1.Deployments.FeatureFlags { get }
        }
    }
}

extension VercelContracts1.V1.Deployments: HTTP.Interface {}

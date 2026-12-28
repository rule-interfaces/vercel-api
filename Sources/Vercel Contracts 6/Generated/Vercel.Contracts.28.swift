public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts6.V1.Integrations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Installations: Installations.Interface, Sendable {
        public protocol Interface {
            var resources: VercelContracts6.V1.Integrations.Installations.Resources { get }
        }
    }
}

extension VercelContracts6.V1.Integrations.Installations: HTTP.Interface {}

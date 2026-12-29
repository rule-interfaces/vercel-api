public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts6.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Deployments: Deployments.Interface, Sendable {
        public protocol Interface {
            var events: VercelContracts6.V3.Deployments.Events { get }
        }
    }
}

extension VercelContracts6.V3.Deployments: HTTP.Interface {}

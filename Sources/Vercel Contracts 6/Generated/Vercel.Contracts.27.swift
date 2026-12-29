public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts6 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V6: V6.Interface, Sendable {
        public protocol Interface {
            var domains: VercelContracts6.V6.Domains { get }
            var user: VercelContracts6.V6.User { get }
            var deployments: VercelContracts6.V6.Deployments { get }
        }
    }
}

extension VercelContracts6.V6: HTTP.Interface {}

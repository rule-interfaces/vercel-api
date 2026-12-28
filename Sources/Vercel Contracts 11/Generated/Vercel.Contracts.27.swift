public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts11 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V6: V6.Interface, Sendable {
        public protocol Interface {
            var domains: VercelContracts11.V6.Domains { get }
            var user: VercelContracts11.V6.User { get }
            var deployments: VercelContracts11.V6.Deployments { get }
        }
    }
}

extension VercelContracts11.V6: HTTP.Interface {}

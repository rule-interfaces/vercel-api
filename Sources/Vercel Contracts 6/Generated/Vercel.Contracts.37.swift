public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts6 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V7: V7.Interface, Sendable {
        public protocol Interface {
            var domains: VercelContracts6.V7.Domains { get }
            var deployments: VercelContracts6.V7.Deployments { get }
        }
    }
}

extension VercelContracts6.V7: HTTP.Interface {}

public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts11 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V7: V7.Interface, Sendable {
        public protocol Interface {
            var domains: VercelContracts11.V7.Domains { get }
            var deployments: VercelContracts11.V7.Deployments { get }
        }
    }
}

extension VercelContracts11.V7: HTTP.Interface {}

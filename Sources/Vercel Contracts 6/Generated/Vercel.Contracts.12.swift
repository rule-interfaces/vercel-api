public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts6 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V13: V13.Interface, Sendable {
        public protocol Interface {
            var deployments: VercelContracts6.V13.Deployments { get }
        }
    }
}

extension VercelContracts6.V13: HTTP.Interface {}

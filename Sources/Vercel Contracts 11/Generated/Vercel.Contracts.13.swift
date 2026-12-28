public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts11 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V12: V12.Interface, Sendable {
        public protocol Interface {
            var deployments: VercelContracts11.V12.Deployments { get }
        }
    }
}

extension VercelContracts11.V12: HTTP.Interface {}

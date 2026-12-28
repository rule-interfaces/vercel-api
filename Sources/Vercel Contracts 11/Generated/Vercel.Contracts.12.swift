public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts11.V12 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Deployments: Deployments.Interface, Sendable {
        public protocol Interface {
            var cancel: VercelContracts11.V12.Deployments.Cancel { get }
        }
    }
}

extension VercelContracts11.V12.Deployments: HTTP.Interface {}

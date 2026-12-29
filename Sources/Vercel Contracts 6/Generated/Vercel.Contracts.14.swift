public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts6.V12 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Deployments: Deployments.Interface, Sendable {
        public protocol Interface {
            var cancel: VercelContracts6.V12.Deployments.Cancel { get }
        }
    }
}

extension VercelContracts6.V12.Deployments: HTTP.Interface {}

extension VercelContracts6 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V12: V12.Interface, Sendable {
        public protocol Interface {
            var deployments: VercelContracts6.V12.Deployments { get }
        }
    }
}

extension VercelContracts6.V12: HTTP.Interface {}

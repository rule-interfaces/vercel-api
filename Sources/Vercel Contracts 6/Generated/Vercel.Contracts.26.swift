public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts6.V6 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Deployments: Deployments.Interface, Sendable {
        public protocol Interface {
            var files: VercelContracts6.V6.Deployments.Files { get }
        }
    }
}

extension VercelContracts6.V6.Deployments: HTTP.Interface {}

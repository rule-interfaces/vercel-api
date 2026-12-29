public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts5.V8 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Deployments: Deployments.Interface, Sendable {
        public protocol Interface {
            var files: VercelContracts5.V8.Deployments.Files { get }
        }
    }
}

extension VercelContracts5.V8.Deployments: HTTP.Interface {}

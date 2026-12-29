public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts5 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V8: V8.Interface, Sendable {
        public protocol Interface {
            var artifacts: VercelContracts5.V8.Artifacts { get }
            var certs: VercelContracts5.V8.Certs { get }
            var deployments: VercelContracts5.V8.Deployments { get }
        }
    }
}

extension VercelContracts5.V8: HTTP.Interface {}

public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts10.V8 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Deployments: Deployments.Interface, Sendable {
        public protocol Interface {
            var files: VercelContracts10.V8.Deployments.Files { get }
        }
    }
}

extension VercelContracts10.V8.Deployments: HTTP.Interface {}

extension VercelContracts10 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V8: V8.Interface, Sendable {
        public protocol Interface {
            var artifacts: VercelContracts10.V8.Artifacts { get }
            var certs: VercelContracts10.V8.Certs { get }
            var deployments: VercelContracts10.V8.Deployments { get }
        }
    }
}

extension VercelContracts10.V8: HTTP.Interface {}

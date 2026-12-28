public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts8.V1.VercelCi {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Invocations: Invocations.Interface, Sendable {
        public protocol Interface {
            var attempts: VercelContracts8.V1.VercelCi.Invocations.Attempts { get }
            var tree: VercelContracts8.V1.VercelCi.Invocations.Tree { get }
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations: HTTP.Interface {}

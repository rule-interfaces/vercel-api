public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts5.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct VercelCi: VercelCi.Interface, Sendable {
        public protocol Interface {
            var invocations: VercelContracts5.V2.VercelCi.Invocations { get }
            var branches: VercelContracts5.V2.VercelCi.Branches { get }
        }
    }
}

extension VercelContracts5.V2.VercelCi: HTTP.Interface {}

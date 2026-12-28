public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts12 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V11: V11.Interface, Sendable {
        public protocol Interface {
            var projects: VercelContracts12.V11.Projects { get }
        }
    }
}

extension VercelContracts12.V11: HTTP.Interface {}

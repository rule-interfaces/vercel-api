public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts6 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V10: V10.Interface, Sendable {
        public protocol Interface {
            var projects: VercelContracts6.V10.Projects { get }
        }
    }
}

extension VercelContracts6.V10: HTTP.Interface {}

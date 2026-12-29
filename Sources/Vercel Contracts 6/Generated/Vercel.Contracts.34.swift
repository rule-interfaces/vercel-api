public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts6 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V9: V9.Interface, Sendable {
        public protocol Interface {
            var domains: VercelContracts6.V9.Domains { get }
            var projects: VercelContracts6.V9.Projects { get }
        }
    }
}

extension VercelContracts6.V9: HTTP.Interface {}

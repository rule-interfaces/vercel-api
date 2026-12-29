public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts5.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Connect: Connect.Interface, Sendable {
        public protocol Interface {
            var connectors: VercelContracts5.V2.Connect.Connectors { get }
            var projects: VercelContracts5.V2.Connect.Projects { get }
        }
    }
}

extension VercelContracts5.V2.Connect: HTTP.Interface {}

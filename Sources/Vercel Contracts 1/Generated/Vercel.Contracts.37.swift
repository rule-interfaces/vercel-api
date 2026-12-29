public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts1.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Connect: Connect.Interface, Sendable {
        public protocol Interface {
            var networks: VercelContracts1.V1.Connect.Networks { get }
            var connectors: VercelContracts1.V1.Connect.Connectors { get }
            var token: VercelContracts1.V1.Connect.Token { get }
            var authorize: VercelContracts1.V1.Connect.Authorize { get }
        }
    }
}

extension VercelContracts1.V1.Connect: HTTP.Interface {}

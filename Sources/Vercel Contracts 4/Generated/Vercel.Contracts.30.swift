public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts4.V1.Connect.Connectors {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Managed: Managed.Interface, Sendable {
        public protocol Interface {
            var eject: VercelContracts4.V1.Connect.Connectors.Managed.Eject { get }
        }
    }
}

extension VercelContracts4.V1.Connect.Connectors.Managed: HTTP.Interface {}

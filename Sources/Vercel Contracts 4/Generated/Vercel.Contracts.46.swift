public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts4.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Security: Security.Interface, Sendable {
        public protocol Interface {
            var attackMode: VercelContracts4.V1.Security.AttackMode { get }
            var firewall: VercelContracts4.V1.Security.Firewall { get }
            var pageIntegrity: VercelContracts4.V1.Security.PageIntegrity { get }
        }
    }
}

extension VercelContracts4.V1.Security: HTTP.Interface {}

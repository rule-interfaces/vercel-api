public import HTTP
public import HTTP_Router_Interface
public import Interface
public import Vercel_Contracts_14
public import Vercel_Contracts_3
public import Vercel_Contracts_4

extension VercelContracts19.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Security: Security.Interface, Sendable {
        public protocol Interface {
            var attackMode: VercelContracts19.V1.Security.AttackMode { get }
            var firewall: VercelContracts19.V1.Security.Firewall { get }
            var pageIntegrity: VercelContracts19.V1.Security.PageIntegrity { get }
        }
    }
}

extension VercelContracts19.V1.Security: HTTP.Interface {}

public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts4.V1.Security {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Firewall: Firewall.Interface, Sendable {
        public protocol Interface {
            var config: VercelContracts4.V1.Security.Firewall.Config { get }
            var teamConfig: VercelContracts4.V1.Security.Firewall.TeamConfig { get }
            var attackStatus: VercelContracts4.V1.Security.Firewall.AttackStatus { get }
            var bypass: VercelContracts4.V1.Security.Firewall.Bypass { get }
            var events: VercelContracts4.V1.Security.Firewall.Events { get }
        }
    }
}

extension VercelContracts4.V1.Security.Firewall: HTTP.Interface {}

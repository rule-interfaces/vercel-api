public import HTTP
public import HTTP_Router_Interface
public import Interface
public import Vercel_Contracts_14
public import Vercel_Contracts_3
public import Vercel_Contracts_4

extension VercelContracts19.V1.Security {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Firewall: Firewall.Interface, Sendable {
        public protocol Interface {
            var config: VercelContracts3.V1.Security.Firewall.Config { get }
            var teamConfig: VercelContracts14.V1.Security.Firewall.TeamConfig { get }
            var attackStatus: VercelContracts4.V1.Security.Firewall.AttackStatus { get }
            var bypass: VercelContracts4.V1.Security.Firewall.Bypass { get }
            var events: VercelContracts4.V1.Security.Firewall.Events { get }
        }
    }
}

extension VercelContracts19.V1.Security.Firewall: HTTP.Interface {}

extension VercelContracts19.V1.Security.Firewall {
    public typealias Config = VercelContracts3.V1.Security.Firewall.Config
}

extension VercelContracts19.V1.Security.Firewall {
    public typealias TeamConfig = VercelContracts14.V1.Security.Firewall.TeamConfig
}

extension VercelContracts19.V1.Security.Firewall {
    public typealias AttackStatus = VercelContracts4.V1.Security.Firewall.AttackStatus
}

extension VercelContracts19.V1.Security.Firewall {
    public typealias Bypass = VercelContracts4.V1.Security.Firewall.Bypass
}

extension VercelContracts19.V1.Security.Firewall {
    public typealias Events = VercelContracts4.V1.Security.Firewall.Events
}

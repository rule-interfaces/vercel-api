public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts6 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Aliases: Aliases.Interface, Sendable {
        public protocol Interface {
            var protectionBypass: VercelContracts6.Aliases.ProtectionBypass { get }
        }
    }
}

extension VercelContracts6.Aliases: HTTP.Interface {}

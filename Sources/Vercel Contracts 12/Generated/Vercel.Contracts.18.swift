public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts12 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Aliases: Aliases.Interface, Sendable {
        public protocol Interface {
            var protectionBypass: VercelContracts12.Aliases.ProtectionBypass { get }
        }
    }
}

extension VercelContracts12.Aliases: HTTP.Interface {}

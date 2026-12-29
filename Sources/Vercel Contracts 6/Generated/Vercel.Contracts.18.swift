public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts6.V5 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct User: User.Interface, Sendable {
        public protocol Interface {
            var tokens: VercelContracts6.V5.User.Tokens { get }
        }
    }
}

extension VercelContracts6.V5.User: HTTP.Interface {}

extension VercelContracts6 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V5: V5.Interface, Sendable {
        public protocol Interface {
            var domains: VercelContracts6.V5.Domains { get }
            var user: VercelContracts6.V5.User { get }
        }
    }
}

extension VercelContracts6.V5: HTTP.Interface {}

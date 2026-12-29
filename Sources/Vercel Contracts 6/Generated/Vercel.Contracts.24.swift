public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts6.V6 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct User: User.Interface, Sendable {
        public protocol Interface {
            var tokens: VercelContracts6.V6.User.Tokens { get }
        }
    }
}

extension VercelContracts6.V6.User: HTTP.Interface {}

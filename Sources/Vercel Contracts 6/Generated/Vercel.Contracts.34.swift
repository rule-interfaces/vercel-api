public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts6.V1.Integrations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sso: Sso.Interface, Sendable {
        public protocol Interface {
            var token: VercelContracts6.V1.Integrations.Sso.Token { get }
        }
    }
}

extension VercelContracts6.V1.Integrations.Sso: HTTP.Interface {}

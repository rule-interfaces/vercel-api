public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts3.V1.Integrations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sso: Sso.Interface, Sendable {
        public protocol Interface {
            var token: VercelContracts3.V1.Integrations.Sso.Token { get }
        }
    }
}

extension VercelContracts3.V1.Integrations.Sso: HTTP.Interface {}

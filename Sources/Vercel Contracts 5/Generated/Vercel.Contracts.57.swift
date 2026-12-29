public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts5.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Integrations: Integrations.Interface, Sendable {
        public protocol Interface {
            var logDrains: VercelContracts5.V2.Integrations.LogDrains { get }
        }
    }
}

extension VercelContracts5.V2.Integrations: HTTP.Interface {}

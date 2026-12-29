public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts3.V1.Integrations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Integration: Integration.Interface, Sendable {
        public protocol Interface {
            var products: VercelContracts3.V1.Integrations.Integration.Products { get }
        }
    }
}

extension VercelContracts3.V1.Integrations.Integration: HTTP.Interface {}

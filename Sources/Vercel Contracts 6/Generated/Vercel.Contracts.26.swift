public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts6.V1.Integrations.Integration {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Products: Products.Interface, Sendable {
        public protocol Interface {
            var plans: VercelContracts6.V1.Integrations.Integration.Products.Plans { get }
        }
    }
}

extension VercelContracts6.V1.Integrations.Integration.Products: HTTP.Interface {}

extension VercelContracts6.V1.Integrations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Integration: Integration.Interface, Sendable {
        public protocol Interface {
            var products: VercelContracts6.V1.Integrations.Integration.Products { get }
        }
    }
}

extension VercelContracts6.V1.Integrations.Integration: HTTP.Interface {}

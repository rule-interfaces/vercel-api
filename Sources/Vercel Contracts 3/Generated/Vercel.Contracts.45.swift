public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts3.V1.Integrations.Integration {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Products: Products.Interface, Sendable {
        public protocol Interface {
            var plans: VercelContracts3.V1.Integrations.Integration.Products.Plans { get }
        }
    }
}

extension VercelContracts3.V1.Integrations.Integration.Products: HTTP.Interface {}

public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts3.V1.Installations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Products: Products.Interface, Sendable {
        public protocol Interface {
            var resources: VercelContracts3.V1.Installations.Products.Resources { get }
        }
    }
}

extension VercelContracts3.V1.Installations.Products: HTTP.Interface {}

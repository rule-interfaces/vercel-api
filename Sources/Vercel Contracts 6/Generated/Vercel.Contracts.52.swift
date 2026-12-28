public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts6.V1.Installations.Products {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Resources: Resources.Interface, Sendable {
        public protocol Interface {
            var secrets: VercelContracts6.V1.Installations.Products.Resources.Secrets { get }
        }
    }
}

extension VercelContracts6.V1.Installations.Products.Resources: HTTP.Interface {}

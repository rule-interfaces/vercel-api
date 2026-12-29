public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts4.V1.Security {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PageIntegrity: PageIntegrity.Interface, Sendable {
        public protocol Interface {
            var config: VercelContracts4.V1.Security.PageIntegrity.Config { get }
            var inventory: VercelContracts4.V1.Security.PageIntegrity.Inventory { get }
            var resources: VercelContracts4.V1.Security.PageIntegrity.Resources { get }
        }
    }
}

extension VercelContracts4.V1.Security.PageIntegrity: HTTP.Interface {}

public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts4.V1.Security.PageIntegrity.Resources {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Delete: Delete.Interface, Sendable {
        public protocol Interface {
            var batch: VercelContracts4.V1.Security.PageIntegrity.Resources.Delete.Batch { get }
        }
    }
}

extension VercelContracts4.V1.Security.PageIntegrity.Resources.Delete: HTTP.Interface {}

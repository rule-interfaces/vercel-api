public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts2.V1.Registrar.Domains {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ContactInfo: ContactInfo.Interface, Sendable {
        public protocol Interface {
            var schema: VercelContracts2.V1.Registrar.Domains.ContactInfo.Schema { get }
        }
    }
}

extension VercelContracts2.V1.Registrar.Domains.ContactInfo: HTTP.Interface {}

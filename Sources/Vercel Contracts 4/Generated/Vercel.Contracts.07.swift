public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts4.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Kms: Kms.Interface, Sendable {
        public protocol Interface {
            var issuers: VercelContracts4.V1.Kms.Issuers { get }
        }
    }
}

extension VercelContracts4.V1.Kms: HTTP.Interface {}

public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts7.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Kms: Kms.Interface, Sendable {
        public protocol Interface {
            var issuers: VercelContracts7.V1.Kms.Issuers { get }
        }
    }
}

extension VercelContracts7.V1.Kms: HTTP.Interface {}

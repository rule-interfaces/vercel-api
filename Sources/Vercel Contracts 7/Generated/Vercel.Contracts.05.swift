public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts7.V1.Kms.Issuers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sign: Sign.Interface, Sendable {
        public protocol Interface {
            var message: VercelContracts7.V1.Kms.Issuers.Sign.Message { get }
            var token: VercelContracts7.V1.Kms.Issuers.Sign.Token { get }
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Sign: HTTP.Interface {}

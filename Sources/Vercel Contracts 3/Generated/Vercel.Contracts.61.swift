public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts3.V1.Installations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Credentials: Credentials.Interface, Sendable {
        public protocol Interface {
            var rotate: VercelContracts3.V1.Installations.Credentials.Rotate { get }
            var revoke: VercelContracts3.V1.Installations.Credentials.Revoke { get }
        }
    }
}

extension VercelContracts3.V1.Installations.Credentials: HTTP.Interface {}

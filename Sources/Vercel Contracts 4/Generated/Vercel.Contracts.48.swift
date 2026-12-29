public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts4.V1.Storage.Stores {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Integration: Integration.Interface, Sendable {
        public protocol Interface {
            var direct: VercelContracts4.V1.Storage.Stores.Integration.Direct { get }
        }
    }
}

extension VercelContracts4.V1.Storage.Stores.Integration: HTTP.Interface {}

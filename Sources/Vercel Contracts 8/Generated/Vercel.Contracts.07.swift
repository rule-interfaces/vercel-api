public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts8.V1.Storage.Stores {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Integration: Integration.Interface, Sendable {
        public protocol Interface {
            var direct: VercelContracts8.V1.Storage.Stores.Integration.Direct { get }
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration: HTTP.Interface {}

extension VercelContracts8.V1.Storage {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stores: Stores.Interface, Sendable {
        public protocol Interface {
            var integration: VercelContracts8.V1.Storage.Stores.Integration { get }
        }
    }
}

extension VercelContracts8.V1.Storage.Stores: HTTP.Interface {}

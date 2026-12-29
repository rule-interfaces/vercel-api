public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts4.V1.Storage {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stores: Stores.Interface, Sendable {
        public protocol Interface {
            var integration: VercelContracts4.V1.Storage.Stores.Integration { get }
        }
    }
}

extension VercelContracts4.V1.Storage.Stores: HTTP.Interface {}

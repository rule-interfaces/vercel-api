public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts8.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Storage: Storage.Interface, Sendable {
        public protocol Interface {
            var stores: VercelContracts8.V1.Storage.Stores { get }
        }
    }
}

extension VercelContracts8.V1.Storage: HTTP.Interface {}

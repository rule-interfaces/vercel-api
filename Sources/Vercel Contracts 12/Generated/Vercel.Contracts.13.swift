public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts12 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Storage: Storage.Interface, Sendable {
        public protocol Interface {
            var stores: VercelContracts12.Storage.Stores { get }
        }
    }
}

extension VercelContracts12.Storage: HTTP.Interface {}

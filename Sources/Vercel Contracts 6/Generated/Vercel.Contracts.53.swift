public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts6 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Storage: Storage.Interface, Sendable {
        public protocol Interface {
            var stores: VercelContracts6.Storage.Stores { get }
        }
    }
}

extension VercelContracts6.Storage: HTTP.Interface {}

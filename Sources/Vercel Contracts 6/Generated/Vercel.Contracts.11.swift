public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts6.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            var types: VercelContracts6.V1.Events.Types { get }
        }
    }
}

extension VercelContracts6.V1.Events: HTTP.Interface {}

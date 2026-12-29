public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts3.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            var types: VercelContracts3.V1.Events.Types { get }
        }
    }
}

extension VercelContracts3.V1.Events: HTTP.Interface {}

public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts1.V1.Networking {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Privatelink: Privatelink.Interface, Sendable {
        public protocol Interface {
            var endpoints: VercelContracts1.V1.Networking.Privatelink.Endpoints { get }
        }
    }
}

extension VercelContracts1.V1.Networking.Privatelink: HTTP.Interface {}

public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts4.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Networking: Networking.Interface, Sendable {
        public protocol Interface {
            var privatelink: VercelContracts4.V1.Networking.Privatelink { get }
            var networks: VercelContracts4.V1.Networking.Networks { get }
        }
    }
}

extension VercelContracts4.V1.Networking: HTTP.Interface {}

public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts4.V1.Networking {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Networks: Networks.Interface, Sendable {
        public protocol Interface {
            var privatelink: VercelContracts4.V1.Networking.Networks.Privatelink { get }
        }
    }
}

extension VercelContracts4.V1.Networking.Networks: HTTP.Interface {}

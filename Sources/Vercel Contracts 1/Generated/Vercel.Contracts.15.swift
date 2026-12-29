public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts1.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AiGateway: AiGateway.Interface, Sendable {
        public protocol Interface {
            var routers: VercelContracts1.V1.AiGateway.Routers { get }
        }
    }
}

extension VercelContracts1.V1.AiGateway: HTTP.Interface {}

public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts10 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AiGateway: AiGateway.Interface, Sendable {
        public protocol Interface {
            var byokCredentials: VercelContracts10.AiGateway.ByokCredentials { get }
            var virtualModelConfigs: VercelContracts10.AiGateway.VirtualModelConfigs { get }
            var rules: VercelContracts10.AiGateway.Rules { get }
            var budgets: VercelContracts10.AiGateway.Budgets { get }
        }
    }
}

extension VercelContracts10.AiGateway: HTTP.Interface {}

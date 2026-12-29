public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts5 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AiGateway: AiGateway.Interface, Sendable {
        public protocol Interface {
            var byokCredentials: VercelContracts5.AiGateway.ByokCredentials { get }
            var virtualModelConfigs: VercelContracts5.AiGateway.VirtualModelConfigs { get }
            var rules: VercelContracts5.AiGateway.Rules { get }
            var budgets: VercelContracts5.AiGateway.Budgets { get }
        }
    }
}

extension VercelContracts5.AiGateway: HTTP.Interface {}

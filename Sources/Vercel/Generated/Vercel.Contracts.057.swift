public import Vercel_Calls_1
public import Vercel_Contracts_3
import Vercel_Contracts_7

extension Vercel.Path.V1.Installation {
    public struct Resources: Sendable {
        package let contract: VercelContracts.API
        package let integrationConfigurationId: String
    }
}

extension Vercel.Path.V1.Installation {
    public var resources: Vercel.Path.V1.Installation.Resources { .init(contract: contract, integrationConfigurationId: integrationConfigurationId) }
}

extension Vercel.Path.V1.Installation.Resources {
    public func list() async throws(Vercel.Failure) -> VercelContracts3.V1.Installations.Resources.Reply.List {
        try await self.contract.v1.installations.resources.list(integrationConfigurationId: self.integrationConfigurationId)
    }
}

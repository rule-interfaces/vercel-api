public import Vercel_Calls_1
import Vercel_Contracts_20
public import Vercel_Contracts_6
public import Vercel_Types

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
    public func list() async throws(Vercel.Failure) -> VercelContracts6.V1.Installations.Resources.Reply.List {
        try await self.contract.v1.installations.resources.list(integrationConfigurationId: self.integrationConfigurationId)
    }
}

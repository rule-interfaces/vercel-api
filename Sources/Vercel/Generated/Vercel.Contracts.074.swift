public import Vercel_Calls_1
import Vercel_Contracts_20
public import Vercel_Contracts_6
public import Vercel_Types

extension Vercel.Path.V1.Installation.Resource.Experimentation {
    public struct Items: Sendable {
        package let contract: VercelContracts.API
        package let integrationConfigurationId: String
        package let resourceId: String
    }
}

extension Vercel.Path.V1.Installation.Resource.Experimentation {
    public var items: Vercel.Path.V1.Installation.Resource.Experimentation.Items { .init(contract: contract, integrationConfigurationId: integrationConfigurationId, resourceId: resourceId) }
}

extension Vercel.Path.V1.Installation.Resource.Experimentation.Items {
    public func create(items: [VercelContracts6.V1.Installations.Resources.Experimentation.Items.Request.Create.Items]) async throws(Vercel.Failure) {
        try await self.contract.v1.installations.resources.experimentation.items.create(
            integrationConfigurationId: self.integrationConfigurationId,
            resourceId: self.resourceId,
            VercelContracts6.V1.Installations.Resources.Experimentation.Items.Request.Create(items: items)
        )
    }
}

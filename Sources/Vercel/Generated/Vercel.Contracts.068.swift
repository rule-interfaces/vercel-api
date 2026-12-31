public import Vercel_Calls_1
public import Vercel_Contracts_3
import Vercel_Contracts_7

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
    public func create(items: [VercelContracts3.V1.Installations.Resources.Experimentation.Items.Request.Create.Items]) async throws(Vercel.Failure) {
        try await self.contract.v1.installations.resources.experimentation.items.create(
            integrationConfigurationId: self.integrationConfigurationId,
            resourceId: self.resourceId,
            VercelContracts3.V1.Installations.Resources.Experimentation.Items.Request.Create(items: items)
        )
    }
}

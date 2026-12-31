public import Vercel_Calls_1
public import Vercel_Contracts_3
import Vercel_Contracts_7

extension Vercel.Path.V1.Installation.Resource.Experimentation {
    public struct Item: Sendable {
        package let contract: VercelContracts.API
        package let integrationConfigurationId: String
        package let resourceId: String
        package let itemId: String
    }
}

extension Vercel.Path.V1.Installation.Resource.Experimentation {
    public func item(_ itemId: String) -> Vercel.Path.V1.Installation.Resource.Experimentation.Item {
        .init(contract: contract, integrationConfigurationId: integrationConfigurationId, resourceId: resourceId, itemId: itemId)
    }
}

extension Vercel.Path.V1.Installation.Resource.Experimentation.Item {
    public func update(
        slug: String,
        origin: String,
        name: String? = nil,
        category: VercelContracts3.V1.Installations.Resources.Experimentation.Items.Request.Update.Category? = nil,
        description: String? = nil,
        isArchived: Bool? = nil,
        createdAt: Double? = nil,
        updatedAt: Double? = nil
    ) async throws(Vercel.Failure) {
        try await self.contract.v1.installations.resources.experimentation.items.update(
            integrationConfigurationId: self.integrationConfigurationId,
            resourceId: self.resourceId,
            itemId: self.itemId,
            VercelContracts3.V1.Installations.Resources.Experimentation.Items.Request.Update(
                slug: slug,
                origin: origin,
                name: name,
                category: category,
                description: description,
                isArchived: isArchived,
                createdAt: createdAt,
                updatedAt: updatedAt
            )
        )
    }

    public func delete() async throws(Vercel.Failure) {
        try await self.contract.v1.installations.resources.experimentation.items.delete(integrationConfigurationId: self.integrationConfigurationId, resourceId: self.resourceId, itemId: self.itemId)
    }
}

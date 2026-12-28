public import Vercel_Calls_1

extension Vercel.Path.V1.Installation.Product {
    public struct Resource: Sendable {
        package let contract: VercelContracts.API
        package let integrationConfigurationId: String
        package let integrationProductIdOrSlug: String
        package let resourceId: String
    }
}

extension Vercel.Path.V1.Installation.Product {
    public func resource(_ resourceId: String) -> Vercel.Path.V1.Installation.Product.Resource {
        .init(contract: contract, integrationConfigurationId: integrationConfigurationId, integrationProductIdOrSlug: integrationProductIdOrSlug, resourceId: resourceId)
    }
}

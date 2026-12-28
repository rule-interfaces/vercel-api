public import Vercel_Calls_1

extension Vercel.Path.V1.Installation.Product {
    public struct Resources: Sendable {
        package let contract: VercelContracts.API
        package let integrationConfigurationId: String
        package let integrationProductIdOrSlug: String
    }
}

extension Vercel.Path.V1.Installation.Product {
    public var resources: Vercel.Path.V1.Installation.Product.Resources {
        .init(contract: contract, integrationConfigurationId: integrationConfigurationId, integrationProductIdOrSlug: integrationProductIdOrSlug)
    }
}

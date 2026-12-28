public import Vercel_Calls_1

extension Vercel.Path.V1.Installation {
    public struct Product: Sendable {
        package let contract: VercelContracts.API
        package let integrationConfigurationId: String
        package let integrationProductIdOrSlug: String
    }
}

extension Vercel.Path.V1.Installation {
    public func product(_ integrationProductIdOrSlug: String) -> Vercel.Path.V1.Installation.Product {
        .init(contract: contract, integrationConfigurationId: integrationConfigurationId, integrationProductIdOrSlug: integrationProductIdOrSlug)
    }
}

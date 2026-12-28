public import Vercel_Calls_1

extension Vercel.Path.V1.Installation {
    public struct Products: Sendable {
        package let contract: VercelContracts.API
        package let integrationConfigurationId: String
    }
}

extension Vercel.Path.V1.Installation {
    public var products: Vercel.Path.V1.Installation.Products { .init(contract: contract, integrationConfigurationId: integrationConfigurationId) }
}

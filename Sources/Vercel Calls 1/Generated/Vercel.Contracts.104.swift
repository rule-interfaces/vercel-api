public import Vercel_Types

extension Vercel.Path.V1.Integrations.IntegrationStep {
    public struct Products: Sendable {
        package let contract: VercelContracts.API
        package let integrationIdOrSlug: String
    }
}

extension Vercel.Path.V1.Integrations.IntegrationStep {
    public var products: Vercel.Path.V1.Integrations.IntegrationStep.Products { .init(contract: contract, integrationIdOrSlug: integrationIdOrSlug) }
}

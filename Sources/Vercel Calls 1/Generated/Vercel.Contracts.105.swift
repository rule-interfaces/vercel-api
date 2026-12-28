public import Vercel_Types

extension Vercel.Path.V1.Integrations.IntegrationStep {
    public struct Product: Sendable {
        package let contract: VercelContracts.API
        package let integrationIdOrSlug: String
        package let productIdOrSlug: String
    }
}

extension Vercel.Path.V1.Integrations.IntegrationStep {
    public func product(_ productIdOrSlug: String) -> Vercel.Path.V1.Integrations.IntegrationStep.Product {
        .init(contract: contract, integrationIdOrSlug: integrationIdOrSlug, productIdOrSlug: productIdOrSlug)
    }
}

import Vercel_Contracts_20
public import Vercel_Contracts_6
public import Vercel_Types

extension Vercel.Path.V1.Integrations.IntegrationStep.Product {
    public struct Plans: Sendable {
        package let contract: VercelContracts.API
        package let integrationIdOrSlug: String
        package let productIdOrSlug: String
    }
}

extension Vercel.Path.V1.Integrations.IntegrationStep.Product {
    public var plans: Vercel.Path.V1.Integrations.IntegrationStep.Product.Plans { .init(contract: contract, integrationIdOrSlug: integrationIdOrSlug, productIdOrSlug: productIdOrSlug) }
}

extension Vercel.Path.V1.Integrations.IntegrationStep.Product.Plans {
    public func list(
        integrationConfigurationId: String? = nil,
        metadata: String? = nil,
        source: VercelContracts6.V1.Integrations.Integration.Products.Plans.Request.ListQuery.Source? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts6.V1.Integrations.Integration.Products.Plans.Reply.List {
        try await self.contract.v1.integrations.integration.products.plans.list(
            integrationIdOrSlug: self.integrationIdOrSlug,
            productIdOrSlug: self.productIdOrSlug,
            VercelContracts6.V1.Integrations.Integration.Products.Plans.Request.ListQuery(
                integrationConfigurationId: integrationConfigurationId,
                metadata: metadata,
                source: source,
                teamId: teamId,
                slug: slug
            )
        )
    }
}

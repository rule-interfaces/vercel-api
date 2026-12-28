public import Vercel_Calls_1
import Vercel_Contracts_20
public import Vercel_Contracts_6
public import Vercel_Types

extension Vercel.Path.V1.Installation.Product.Resource {
    public struct Secrets: Sendable {
        package let contract: VercelContracts.API
        package let integrationConfigurationId: String
        package let integrationProductIdOrSlug: String
        package let resourceId: String
    }
}

extension Vercel.Path.V1.Installation.Product.Resource {
    public var secrets: Vercel.Path.V1.Installation.Product.Resource.Secrets {
        .init(contract: contract, integrationConfigurationId: integrationConfigurationId, integrationProductIdOrSlug: integrationProductIdOrSlug, resourceId: resourceId)
    }
}

extension Vercel.Path.V1.Installation.Product.Resource.Secrets {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func replace(secrets: [VercelContracts6.V1.Installations.Products.Resources.Secrets.Request.Replace.Secrets], partial: Bool? = nil) async throws(Vercel.Failure) {
        try await self.contract.v1.installations.products.resources.secrets.replace(
            integrationConfigurationId: self.integrationConfigurationId,
            integrationProductIdOrSlug: self.integrationProductIdOrSlug,
            resourceId: self.resourceId,
            VercelContracts6.V1.Installations.Products.Resources.Secrets.Request.Replace(secrets: secrets, partial: partial)
        )
    }
}

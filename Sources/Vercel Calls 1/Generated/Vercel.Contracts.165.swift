public import JSON
public import Vercel_Contracts_4
import Vercel_Contracts_7

extension Vercel.Path.V1.Storage.Stores.Integration {
    public struct Direct: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Storage.Stores.Integration {
    public var direct: Vercel.Path.V1.Storage.Stores.Integration.Direct { .init(contract: contract) }
}

extension Vercel.Path.V1.Storage.Stores.Integration.Direct {
    public func create(
        name: String,
        integrationConfigurationId: String,
        integrationProductIdOrSlug: VercelContracts4.V1.Storage.Stores.Integration.Direct.Request.Create.IntegrationProductIdOrSlug,
        teamId: String? = nil,
        slug: String? = nil,
        metadata: [String: VercelContracts4.V1.Storage.Stores.Integration.Direct.Request.Create.Metadata]? = nil,
        externalId: String? = nil,
        protocolSettings: JSON? = nil,
        source: VercelContracts4.V1.Storage.Stores.Integration.Direct.Request.Create.Source? = nil,
        billingPlanId: String? = nil,
        paymentMethodId: String? = nil,
        prepaymentAmountCents: Double? = nil
    ) async throws(Vercel.Failure) -> VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create {
        try await self.contract.v1.storage.stores.integration.direct.create(
            VercelContracts4.V1.Storage.Stores.Integration.Direct.Request.CreateQuery(teamId: teamId, slug: slug),
            VercelContracts4.V1.Storage.Stores.Integration.Direct.Request.Create(
                name: name,
                integrationConfigurationId: integrationConfigurationId,
                integrationProductIdOrSlug: integrationProductIdOrSlug,
                metadata: metadata,
                externalId: externalId,
                protocolSettings: protocolSettings,
                source: source,
                billingPlanId: billingPlanId,
                paymentMethodId: paymentMethodId,
                prepaymentAmountCents: prepaymentAmountCents
            )
        )
    }
}

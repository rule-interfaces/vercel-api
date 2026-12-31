public import Vercel_Types

extension Vercel.Path.V1.Integrations {
    public struct IntegrationStep: Sendable {
        package let contract: VercelContracts.API
        package let integrationIdOrSlug: String
    }
}

extension Vercel.Path.V1.Integrations {
    public func integration(_ integrationIdOrSlug: String) -> Vercel.Path.V1.Integrations.IntegrationStep { .init(contract: contract, integrationIdOrSlug: integrationIdOrSlug) }
}

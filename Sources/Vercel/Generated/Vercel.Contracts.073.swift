public import Vercel_Calls_1

extension Vercel.Path.V1.Installation.Resource {
    public struct Experimentation: Sendable {
        package let contract: VercelContracts.API
        package let integrationConfigurationId: String
        package let resourceId: String
    }
}

extension Vercel.Path.V1.Installation.Resource {
    public var experimentation: Vercel.Path.V1.Installation.Resource.Experimentation { .init(contract: contract, integrationConfigurationId: integrationConfigurationId, resourceId: resourceId) }
}

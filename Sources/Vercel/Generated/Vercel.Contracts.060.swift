public import Vercel_Calls_1

extension Vercel.Path.V1.Installation {
    public struct Credentials: Sendable {
        package let contract: VercelContracts.API
        package let integrationConfigurationId: String
    }
}

extension Vercel.Path.V1.Installation {
    public var credentials: Vercel.Path.V1.Installation.Credentials { .init(contract: contract, integrationConfigurationId: integrationConfigurationId) }
}

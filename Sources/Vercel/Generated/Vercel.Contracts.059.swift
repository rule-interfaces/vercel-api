public import Vercel_Calls_1

extension Vercel.Path.V1.Installation {
    public struct Member: Sendable {
        package let contract: VercelContracts.API
        package let integrationConfigurationId: String
    }
}

extension Vercel.Path.V1.Installation {
    public var member: Vercel.Path.V1.Installation.Member { .init(contract: contract, integrationConfigurationId: integrationConfigurationId) }
}

public import Vercel_Calls_1
import Vercel_Contracts_20
public import Vercel_Contracts_6
public import Vercel_Types

extension Vercel.Path.V1.Installation.Credentials {
    public struct Rotate: Sendable {
        package let contract: VercelContracts.API
        package let integrationConfigurationId: String
    }
}

extension Vercel.Path.V1.Installation.Credentials {
    public var rotate: Vercel.Path.V1.Installation.Credentials.Rotate { .init(contract: contract, integrationConfigurationId: integrationConfigurationId) }
}

extension Vercel.Path.V1.Installation.Credentials.Rotate {
    public func create(clientSecret: String, clientId: String? = nil) async throws(Vercel.Failure) -> VercelContracts6.V1.Installations.Credentials.Rotate.Reply.Create {
        try await self.contract.v1.installations.credentials.rotate.create(
            integrationConfigurationId: self.integrationConfigurationId,
            VercelContracts6.V1.Installations.Credentials.Rotate.Request.Create(clientSecret: clientSecret, clientId: clientId)
        )
    }
}

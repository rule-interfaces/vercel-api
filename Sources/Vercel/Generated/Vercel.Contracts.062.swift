public import Vercel_Calls_1
import Vercel_Contracts_20
public import Vercel_Contracts_6
public import Vercel_Types

extension Vercel.Path.V1.Installation.Credentials {
    public struct Revoke: Sendable {
        package let contract: VercelContracts.API
        package let integrationConfigurationId: String
    }
}

extension Vercel.Path.V1.Installation.Credentials {
    public var revoke: Vercel.Path.V1.Installation.Credentials.Revoke { .init(contract: contract, integrationConfigurationId: integrationConfigurationId) }
}

extension Vercel.Path.V1.Installation.Credentials.Revoke {
    public func create(token: String, clientSecret: String, clientId: String? = nil) async throws(Vercel.Failure) -> VercelContracts6.V1.Installations.Credentials.Revoke.Reply.Create {
        try await self.contract.v1.installations.credentials.revoke.create(
            integrationConfigurationId: self.integrationConfigurationId,
            VercelContracts6.V1.Installations.Credentials.Revoke.Request.Create(token: token, clientSecret: clientSecret, clientId: clientId)
        )
    }
}

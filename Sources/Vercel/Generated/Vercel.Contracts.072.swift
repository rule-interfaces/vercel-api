public import Vercel_Calls_1
import Vercel_Contracts_20
public import Vercel_Contracts_6
public import Vercel_Types

extension Vercel.Path.V1.Installation.Resource {
    public struct Secrets: Sendable {
        package let contract: VercelContracts.API
        package let integrationConfigurationId: String
        package let resourceId: String
    }
}

extension Vercel.Path.V1.Installation.Resource {
    public var secrets: Vercel.Path.V1.Installation.Resource.Secrets { .init(contract: contract, integrationConfigurationId: integrationConfigurationId, resourceId: resourceId) }
}

extension Vercel.Path.V1.Installation.Resource.Secrets {
    public func replace(secrets: [VercelContracts6.V1.Installations.Resources.Secrets.Request.Replace.Secrets], partial: Bool? = nil, removeSecrets: [String]? = nil) async throws(Vercel.Failure) {
        try await self.contract.v1.installations.resources.secrets.replace(
            integrationConfigurationId: self.integrationConfigurationId,
            resourceId: self.resourceId,
            VercelContracts6.V1.Installations.Resources.Secrets.Request.Replace(secrets: secrets, partial: partial, removeSecrets: removeSecrets)
        )
    }
}

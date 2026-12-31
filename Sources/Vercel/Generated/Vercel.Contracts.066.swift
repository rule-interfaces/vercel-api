public import Vercel_Calls_1
import Vercel_Contracts_3
import Vercel_Contracts_7
public import Vercel_Types_3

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
    public func replace(secrets: [Vercel.Secrets], partial: Bool? = nil, removeSecrets: [String]? = nil) async throws(Vercel.Failure) {
        try await self.contract.v1.installations.resources.secrets.replace(
            integrationConfigurationId: self.integrationConfigurationId,
            resourceId: self.resourceId,
            VercelContracts3.V1.Installations.Resources.Secrets.Request.Replace(secrets: secrets, partial: partial, removeSecrets: removeSecrets)
        )
    }
}

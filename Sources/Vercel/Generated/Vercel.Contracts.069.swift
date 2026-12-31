public import JSON
public import Vercel_Calls_1
import Vercel_Contracts_3
import Vercel_Contracts_7
public import Vercel_Types_3

extension Vercel.Path.V1.Installation.Resource.Experimentation {
    public struct GlobalConfig: Sendable {
        package let contract: VercelContracts.API
        package let integrationConfigurationId: String
        package let resourceId: String
    }
}

extension Vercel.Path.V1.Installation.Resource.Experimentation {
    public var globalConfig: Vercel.Path.V1.Installation.Resource.Experimentation.GlobalConfig {
        .init(contract: contract, integrationConfigurationId: integrationConfigurationId, resourceId: resourceId)
    }
}

extension Vercel.Path.V1.Installation.Resource.Experimentation.GlobalConfig {
    public func get() async throws(Vercel.Failure) -> Vercel.GetInstallationsByIntegrationConfigurationIdResourcesByResourceIdExperimentationGlobalConfigReply {
        try await self.contract.v1.installations.resources.experimentation.globalConfig.get(integrationConfigurationId: self.integrationConfigurationId, resourceId: self.resourceId)
    }

    public func replace(data: JSON) async throws(Vercel.Failure) -> Vercel.GetInstallationsByIntegrationConfigurationIdResourcesByResourceIdExperimentationGlobalConfigReply {
        try await self.contract.v1.installations.resources.experimentation.globalConfig.replace(
            integrationConfigurationId: self.integrationConfigurationId,
            resourceId: self.resourceId,
            VercelContracts3.V1.Installations.Resources.Experimentation.GlobalConfig.Request.Replace(data: data)
        )
    }

    public func head() async throws(Vercel.Failure) {
        try await self.contract.v1.installations.resources.experimentation.globalConfig.head(integrationConfigurationId: self.integrationConfigurationId, resourceId: self.resourceId)
    }
}

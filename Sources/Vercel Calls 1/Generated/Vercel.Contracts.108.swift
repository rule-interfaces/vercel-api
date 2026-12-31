public import Vercel_Contracts_3
import Vercel_Contracts_7

extension Vercel.Path.V1.Integrations.Installation {
    public struct Resource: Sendable {
        package let contract: VercelContracts.API
        package let integrationConfigurationId: String
        package let resourceId: String
    }
}

extension Vercel.Path.V1.Integrations.Installation {
    public func resource(_ resourceId: String) -> Vercel.Path.V1.Integrations.Installation.Resource {
        .init(contract: contract, integrationConfigurationId: integrationConfigurationId, resourceId: resourceId)
    }
}

extension Vercel.Path.V1.Integrations.Installation.Resource {
    public func create(
        projectId: String,
        teamId: String? = nil,
        slug: String? = nil,
        envVarPrefix: String? = nil,
        envVarEnvironments: [VercelContracts3.V1.Integrations.Installations.Resources.Request.Create.EnvVarEnvironments]? = nil,
        makeEnvVarsSensitive: Bool? = nil
    ) async throws(Vercel.Failure) {
        try await self.contract.v1.integrations.installations.resources.create(
            integrationConfigurationId: self.integrationConfigurationId,
            resourceId: self.resourceId,
            VercelContracts3.V1.Integrations.Installations.Resources.Request.CreateQuery(teamId: teamId, slug: slug),
            VercelContracts3.V1.Integrations.Installations.Resources.Request.Create(
                projectId: projectId,
                envVarPrefix: envVarPrefix,
                envVarEnvironments: envVarEnvironments,
                makeEnvVarsSensitive: makeEnvVarsSensitive
            )
        )
    }
}

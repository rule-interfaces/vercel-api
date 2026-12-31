public import JSON
public import Vercel_Calls_1
public import Vercel_Contracts_6
public import Vercel_Types_2

extension Vercel.Path.V11 {
    public struct Projects: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V11 {
    public var projects: Vercel.Path.V11.Projects { .init(contract: contract) }
}

extension Vercel.Path.V11.Projects {
    public func create(
        name: String,
        teamId: String? = nil,
        slug: String? = nil,
        enablePreviewFeedback: Bool? = nil,
        enableProductionFeedback: Bool? = nil,
        expiration: VercelContracts6.V11.Projects.Request.Create.Expiration? = nil,
        previewDeploymentsDisabled: Bool? = nil,
        previewDeploymentSuffix: String? = nil,
        buildCommand: String? = nil,
        commandForIgnoringBuildStep: String? = nil,
        devCommand: String? = nil,
        environmentVariables: [VercelContracts6.V11.Projects.Request.Create.EnvironmentVariables]? = nil,
        framework: JSON? = nil,
        gitRepository: VercelContracts6.V11.Projects.Request.Create.GitRepository? = nil,
        installCommand: String? = nil,
        skipGitConnectDuringLink: Bool? = nil,
        ssoProtection: VercelContracts6.V11.Projects.Request.Create.SsoProtection? = nil,
        sandbox: Vercel.Sandbox2? = nil,
        outputDirectory: String? = nil,
        publicSource: Bool? = nil,
        rootDirectory: String? = nil,
        serverlessFunctionRegion: String? = nil,
        serverlessFunctionZeroConfigFailover: Bool? = nil,
        oidcTokenConfig: Vercel.OidcTokenConfig2? = nil,
        enableAffectedProjectsDeployments: Bool? = nil,
        resourceConfig: VercelContracts6.V11.Projects.Request.Create.ResourceConfig? = nil
    ) async throws(Vercel.Failure) -> Vercel.Projects2 {
        try await self.contract.v11.projects.create(
            VercelContracts6.V11.Projects.Request.CreateQuery(teamId: teamId, slug: slug),
            VercelContracts6.V11.Projects.Request.Create(
                name: name,
                enablePreviewFeedback: enablePreviewFeedback,
                enableProductionFeedback: enableProductionFeedback,
                expiration: expiration,
                previewDeploymentsDisabled: previewDeploymentsDisabled,
                previewDeploymentSuffix: previewDeploymentSuffix,
                buildCommand: buildCommand,
                commandForIgnoringBuildStep: commandForIgnoringBuildStep,
                devCommand: devCommand,
                environmentVariables: environmentVariables,
                framework: framework,
                gitRepository: gitRepository,
                installCommand: installCommand,
                skipGitConnectDuringLink: skipGitConnectDuringLink,
                ssoProtection: ssoProtection,
                sandbox: sandbox,
                outputDirectory: outputDirectory,
                publicSource: publicSource,
                rootDirectory: rootDirectory,
                serverlessFunctionRegion: serverlessFunctionRegion,
                serverlessFunctionZeroConfigFailover: serverlessFunctionZeroConfigFailover,
                oidcTokenConfig: oidcTokenConfig,
                enableAffectedProjectsDeployments: enableAffectedProjectsDeployments,
                resourceConfig: resourceConfig
            )
        )
    }
}

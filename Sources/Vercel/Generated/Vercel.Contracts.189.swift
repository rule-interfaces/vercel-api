public import Vercel_Calls_1
public import Vercel_Contracts_6

extension Vercel.Path.V13 {
    public struct Deployments: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V13 {
    public var deployments: Vercel.Path.V13.Deployments { .init(contract: contract) }
}

extension Vercel.Path.V13.Deployments {
    public func create(
        name: String,
        forceNew: VercelContracts6.V13.Deployments.Request.CreateQuery.ForceNew? = nil,
        skipAutoDetectionConfirmation: VercelContracts6.V13.Deployments.Request.CreateQuery.SkipAutoDetectionConfirmation? = nil,
        teamId: String? = nil,
        slug: String? = nil,
        buildMachine: String? = nil,
        customEnvironmentSlugOrId: String? = nil,
        deploymentId: String? = nil,
        files: [VercelContracts6.V13.Deployments.Request.Create.Files]? = nil,
        gitAccessToken: String? = nil,
        gitMetadata: VercelContracts6.V13.Deployments.Request.Create.GitMetadata? = nil,
        gitSource: VercelContracts6.V13.Deployments.Request.Create.GitSource? = nil,
        meta: [String: String]? = nil,
        monorepoManager: String? = nil,
        project: String? = nil,
        projectSettings: VercelContracts6.V13.Deployments.Request.Create.ProjectSettings? = nil,
        target: String? = nil,
        withLatestCommit: Bool? = nil
    ) async throws(Vercel.Failure) -> VercelContracts6.V13.Deployments.Reply.Create {
        try await self.contract.v13.deployments.create(
            VercelContracts6.V13.Deployments.Request.CreateQuery(forceNew: forceNew, skipAutoDetectionConfirmation: skipAutoDetectionConfirmation, teamId: teamId, slug: slug),
            VercelContracts6.V13.Deployments.Request.Create(
                name: name,
                buildMachine: buildMachine,
                customEnvironmentSlugOrId: customEnvironmentSlugOrId,
                deploymentId: deploymentId,
                files: files,
                gitAccessToken: gitAccessToken,
                gitMetadata: gitMetadata,
                gitSource: gitSource,
                meta: meta,
                monorepoManager: monorepoManager,
                project: project,
                projectSettings: projectSettings,
                target: target,
                withLatestCommit: withLatestCommit
            )
        )
    }
}

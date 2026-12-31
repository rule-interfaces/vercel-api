public import Vercel_Calls_1
public import Vercel_Contracts_6

extension Vercel.Path.V10 {
    public struct Projects: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V10 {
    public var projects: Vercel.Path.V10.Projects { .init(contract: contract) }
}

extension Vercel.Path.V10.Projects {
    public func list(
        from: String? = nil,
        since: Double? = nil,
        until: Double? = nil,
        gitForkProtection: VercelContracts6.V10.Projects.Request.ListQuery.GitForkProtection? = nil,
        limit: String? = nil,
        search: String? = nil,
        ids: String? = nil,
        repo: String? = nil,
        repoId: String? = nil,
        repoUrl: String? = nil,
        excludeRepos: String? = nil,
        edgeConfigId: String? = nil,
        edgeConfigTokenId: String? = nil,
        deprecated: Bool? = nil,
        elasticConcurrencyEnabled: VercelContracts6.V10.Projects.Request.ListQuery.ElasticConcurrencyEnabled? = nil,
        staticIpsEnabled: VercelContracts6.V10.Projects.Request.ListQuery.StaticIpsEnabled? = nil,
        buildMachineTypes: String? = nil,
        buildQueueConfiguration: VercelContracts6.V10.Projects.Request.ListQuery.BuildQueueConfiguration? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts6.V10.Projects.Reply.List? {
        try await self.contract.v10.projects.list(
            VercelContracts6.V10.Projects.Request.ListQuery(
                from: from,
                since: since,
                until: until,
                gitForkProtection: gitForkProtection,
                limit: limit,
                search: search,
                ids: ids,
                repo: repo,
                repoId: repoId,
                repoUrl: repoUrl,
                excludeRepos: excludeRepos,
                edgeConfigId: edgeConfigId,
                edgeConfigTokenId: edgeConfigTokenId,
                deprecated: deprecated,
                elasticConcurrencyEnabled: elasticConcurrencyEnabled,
                staticIpsEnabled: staticIpsEnabled,
                buildMachineTypes: buildMachineTypes,
                buildQueueConfiguration: buildQueueConfiguration,
                teamId: teamId,
                slug: slug
            )
        )
    }
}

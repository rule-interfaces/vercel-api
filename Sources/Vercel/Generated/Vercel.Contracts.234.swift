public import Vercel_Calls_1
public import Vercel_Contracts_11
public import Vercel_Types

extension Vercel.Path.V7 {
    public struct Deployments: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V7 {
    public var deployments: Vercel.Path.V7.Deployments { .init(contract: contract) }
}

extension Vercel.Path.V7.Deployments {
    public func list(
        app: String? = nil,
        from: Double? = nil,
        limit: Double? = nil,
        projectId: String? = nil,
        projectIds: [String]? = nil,
        ids: [String]? = nil,
        target: String? = nil,
        to: Double? = nil,
        users: String? = nil,
        creators: String? = nil,
        since: Double? = nil,
        until: Double? = nil,
        state: String? = nil,
        rollbackCandidate: Bool? = nil,
        branch: String? = nil,
        sha: String? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts11.V7.Deployments.Reply.List {
        try await self.contract.v7.deployments.list(
            VercelContracts11.V7.Deployments.Request.ListQuery(
                app: app,
                from: from,
                limit: limit,
                projectId: projectId,
                projectIds: projectIds,
                ids: ids,
                target: target,
                to: to,
                users: users,
                creators: creators,
                since: since,
                until: until,
                state: state,
                rollbackCandidate: rollbackCandidate,
                branch: branch,
                sha: sha,
                teamId: teamId,
                slug: slug
            )
        )
    }
}

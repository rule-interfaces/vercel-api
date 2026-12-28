public import Vercel_Calls_1
public import Vercel_Contracts_12
public import Vercel_Types

extension Vercel.Path.V4 {
    public struct Aliases: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V4 {
    public var aliases: Vercel.Path.V4.Aliases { .init(contract: contract) }
}

extension Vercel.Path.V4.Aliases {
    public func list(
        domain: VercelContracts12.V4.Aliases.Request.ListQuery.Domain? = nil,
        from: Double? = nil,
        limit: Double? = nil,
        projectId: String? = nil,
        since: Double? = nil,
        until: Double? = nil,
        rollbackDeploymentId: String? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts12.V4.Aliases.Reply.List {
        try await self.contract.v4.aliases.list(
            VercelContracts12.V4.Aliases.Request.ListQuery(
                domain: domain,
                from: from,
                limit: limit,
                projectId: projectId,
                since: since,
                until: until,
                rollbackDeploymentId: rollbackDeploymentId,
                teamId: teamId,
                slug: slug
            )
        )
    }
}

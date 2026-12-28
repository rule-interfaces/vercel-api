public import Vercel_Calls_1
public import Vercel_Contracts_12
public import Vercel_Types

extension Vercel.Path.V4 {
    public struct Alias: Sendable {
        package let contract: VercelContracts.API
        package let idOrAlias: String
    }
}

extension Vercel.Path.V4 {
    public func alias(_ idOrAlias: String) -> Vercel.Path.V4.Alias { .init(contract: contract, idOrAlias: idOrAlias) }
}

extension Vercel.Path.V4.Alias {
    public func get(
        from: Double? = nil,
        projectId: String? = nil,
        since: Double? = nil,
        until: Double? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts12.V4.Aliases.Reply.Get {
        try await self.contract.v4.aliases.get(
            idOrAlias: self.idOrAlias,
            VercelContracts12.V4.Aliases.Request.GetQuery(from: from, projectId: projectId, since: since, until: until, teamId: teamId, slug: slug)
        )
    }
}

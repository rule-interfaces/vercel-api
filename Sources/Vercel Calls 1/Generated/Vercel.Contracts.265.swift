import Vercel_Contracts_19
import Vercel_Contracts_20
public import Vercel_Contracts_3
public import Vercel_Types

extension Vercel.Path.V1.Project.Promote {
    public struct Aliases: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
    }
}

extension Vercel.Path.V1.Project.Promote {
    public var aliases: Vercel.Path.V1.Project.Promote.Aliases { .init(contract: contract, idOrName: idOrName) }
}

extension Vercel.Path.V1.Project.Promote.Aliases {
    public func list(
        limit: Double? = nil,
        since: Double? = nil,
        until: Double? = nil,
        failedOnly: Bool? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts3.V1.Projects.Promote.Aliases.Reply.List {
        try await self.contract.v1.projects.promote.aliases.list(
            idOrName: self.idOrName,
            VercelContracts3.V1.Projects.Promote.Aliases.Request.ListQuery(limit: limit, since: since, until: until, failedOnly: failedOnly, teamId: teamId, slug: slug)
        )
    }
}

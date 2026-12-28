public import Vercel_Contracts_1
import Vercel_Contracts_19
import Vercel_Contracts_20
public import Vercel_Types

extension Vercel.Path.V1.Project {
    public struct Daemons: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
    }
}

extension Vercel.Path.V1.Project {
    public var daemons: Vercel.Path.V1.Project.Daemons { .init(contract: contract, idOrName: idOrName) }
}

extension Vercel.Path.V1.Project.Daemons {
    public func list(
        limit: String? = nil,
        cursor: String? = nil,
        scopeType: VercelContracts1.V1.Projects.Daemons.Request.ListQuery.ScopeType? = nil,
        scopeValue: String? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts1.V1.Projects.Daemons.Reply.List {
        try await self.contract.v1.projects.daemons.list(
            idOrName: self.idOrName,
            VercelContracts1.V1.Projects.Daemons.Request.ListQuery(limit: limit, cursor: cursor, scopeType: scopeType, scopeValue: scopeValue, teamId: teamId, slug: slug)
        )
    }
}

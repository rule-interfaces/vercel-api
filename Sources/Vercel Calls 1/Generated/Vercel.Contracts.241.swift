public import Vercel_Contracts_1
import Vercel_Contracts_19
import Vercel_Contracts_20
public import Vercel_Types

extension Vercel.Path.V1.Project {
    public struct TrustedSources: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
    }
}

extension Vercel.Path.V1.Project {
    public var trustedSources: Vercel.Path.V1.Project.TrustedSources { .init(contract: contract, idOrName: idOrName) }
}

extension Vercel.Path.V1.Project.TrustedSources {
    public func list(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts1.V1.Projects.TrustedSources.Reply.List {
        try await self.contract.v1.projects.trustedSources.list(idOrName: self.idOrName, VercelContracts1.V1.Projects.TrustedSources.Request.ListQuery(teamId: teamId, slug: slug))
    }

    public func update(
        _ query: VercelContracts1.V1.Projects.TrustedSources.Request.UpdateQuery,
        _ request: VercelContracts1.V1.Projects.TrustedSources.Request.Update
    ) async throws(Vercel.Failure) -> VercelContracts1.V1.Projects.TrustedSources.Reply.Update {
        try await self.contract.v1.projects.trustedSources.update(idOrName: self.idOrName, query, request)
    }
}

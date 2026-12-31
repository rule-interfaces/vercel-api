public import Vercel_Contracts_2
import Vercel_Contracts_7
public import Vercel_Types_4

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
    public func list(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> Vercel.GetProjectTrustedSourcesReply {
        try await self.contract.v1.projects.trustedSources.list(idOrName: self.idOrName, VercelContracts2.V1.Projects.TrustedSources.Request.ListQuery(teamId: teamId, slug: slug))
    }

    public func update(
        teamId: String? = nil,
        slug: String? = nil,
        trustedSources: VercelContracts2.V1.Projects.TrustedSources.Request.Update.TrustedSources? = nil
    ) async throws(Vercel.Failure) -> Vercel.GetProjectTrustedSourcesReply {
        try await self.contract.v1.projects.trustedSources.update(
            idOrName: self.idOrName,
            VercelContracts2.V1.Projects.TrustedSources.Request.UpdateQuery(teamId: teamId, slug: slug),
            VercelContracts2.V1.Projects.TrustedSources.Request.Update(trustedSources: trustedSources)
        )
    }
}

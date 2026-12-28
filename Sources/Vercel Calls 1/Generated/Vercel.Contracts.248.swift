public import Vercel_Contracts_1
import Vercel_Contracts_19
import Vercel_Contracts_20
public import Vercel_Types

extension Vercel.Path.V1.Project.FeatureFlags.Labels {
    public struct Counts: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
    }
}

extension Vercel.Path.V1.Project.FeatureFlags.Labels {
    public var counts: Vercel.Path.V1.Project.FeatureFlags.Labels.Counts { .init(contract: contract, idOrName: idOrName) }
}

extension Vercel.Path.V1.Project.FeatureFlags.Labels.Counts {
    public func list(
        entityKind: String? = nil,
        limit: Int64? = nil,
        cursor: String? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts1.V1.Projects.FeatureFlags.Labels.Counts.Reply.List {
        try await self.contract.v1.projects.featureFlags.labels.counts.list(
            idOrName: self.idOrName,
            VercelContracts1.V1.Projects.FeatureFlags.Labels.Counts.Request.ListQuery(entityKind: entityKind, limit: limit, cursor: cursor, teamId: teamId, slug: slug)
        )
    }
}

public import Vercel_Contracts_1
import Vercel_Contracts_19
import Vercel_Contracts_20
public import Vercel_Types

extension Vercel.Path.V1.Project.FeatureFlags {
    public struct Labels: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
    }
}

extension Vercel.Path.V1.Project.FeatureFlags {
    public var labels: Vercel.Path.V1.Project.FeatureFlags.Labels { .init(contract: contract, idOrName: idOrName) }
}

extension Vercel.Path.V1.Project.FeatureFlags.Labels {
    public func list(
        entityKind: String,
        attributeKey: String,
        limit: Int64? = nil,
        cursor: String? = nil,
        search: String? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts1.V1.Projects.FeatureFlags.Labels.Reply.List {
        try await self.contract.v1.projects.featureFlags.labels.list(
            idOrName: self.idOrName,
            VercelContracts1.V1.Projects.FeatureFlags.Labels.Request.ListQuery(
                entityKind: entityKind,
                attributeKey: attributeKey,
                limit: limit,
                cursor: cursor,
                search: search,
                teamId: teamId,
                slug: slug
            )
        )
    }
}

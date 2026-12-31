public import Vercel_Contracts_2
import Vercel_Contracts_7

extension Vercel.Path.V1.Project.FeatureFlags.Labels {
    public struct Lookup: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
    }
}

extension Vercel.Path.V1.Project.FeatureFlags.Labels {
    public var lookup: Vercel.Path.V1.Project.FeatureFlags.Labels.Lookup { .init(contract: contract, idOrName: idOrName) }
}

extension Vercel.Path.V1.Project.FeatureFlags.Labels.Lookup {
    public func create(
        items: [VercelContracts2.V1.Projects.FeatureFlags.Labels.Lookup.Request.Create.Items],
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts2.V1.Projects.FeatureFlags.Labels.Lookup.Reply.Create {
        try await self.contract.v1.projects.featureFlags.labels.lookup.create(
            idOrName: self.idOrName,
            VercelContracts2.V1.Projects.FeatureFlags.Labels.Lookup.Request.CreateQuery(teamId: teamId, slug: slug),
            VercelContracts2.V1.Projects.FeatureFlags.Labels.Lookup.Request.Create(items: items)
        )
    }
}

public import Vercel_Contracts_1
import Vercel_Contracts_19
import Vercel_Contracts_20
public import Vercel_Types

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
        _ query: VercelContracts1.V1.Projects.FeatureFlags.Labels.Lookup.Request.CreateQuery,
        _ request: VercelContracts1.V1.Projects.FeatureFlags.Labels.Lookup.Request.Create
    ) async throws(Vercel.Failure) -> VercelContracts1.V1.Projects.FeatureFlags.Labels.Lookup.Reply.Create {
        try await self.contract.v1.projects.featureFlags.labels.lookup.create(idOrName: self.idOrName, query, request)
    }
}

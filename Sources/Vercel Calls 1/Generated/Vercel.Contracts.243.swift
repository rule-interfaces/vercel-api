public import JSON
public import Vercel_Contracts_2
import Vercel_Contracts_7

extension Vercel.Path.V1.Project.FeatureFlags.Overrides {
    public struct Sign: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
    }
}

extension Vercel.Path.V1.Project.FeatureFlags.Overrides {
    public var sign: Vercel.Path.V1.Project.FeatureFlags.Overrides.Sign { .init(contract: contract, idOrName: idOrName) }
}

extension Vercel.Path.V1.Project.FeatureFlags.Overrides.Sign {
    public func create(
        overrides: JSON,
        teamId: String? = nil,
        slug: String? = nil,
        environment: String? = nil,
        ttl: Int64? = nil
    ) async throws(Vercel.Failure) -> VercelContracts2.V1.Projects.FeatureFlags.Overrides.Sign.Reply.Create {
        try await self.contract.v1.projects.featureFlags.overrides.sign.create(
            idOrName: self.idOrName,
            VercelContracts2.V1.Projects.FeatureFlags.Overrides.Sign.Request.CreateQuery(teamId: teamId, slug: slug),
            VercelContracts2.V1.Projects.FeatureFlags.Overrides.Sign.Request.Create(overrides: overrides, environment: environment, ttl: ttl)
        )
    }
}

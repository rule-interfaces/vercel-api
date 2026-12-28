public import Vercel_Contracts_1
import Vercel_Contracts_19
import Vercel_Contracts_20
public import Vercel_Types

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
        _ query: VercelContracts1.V1.Projects.FeatureFlags.Overrides.Sign.Request.CreateQuery,
        _ request: VercelContracts1.V1.Projects.FeatureFlags.Overrides.Sign.Request.Create
    ) async throws(Vercel.Failure) -> VercelContracts1.V1.Projects.FeatureFlags.Overrides.Sign.Reply.Create {
        try await self.contract.v1.projects.featureFlags.overrides.sign.create(idOrName: self.idOrName, query, request)
    }
}

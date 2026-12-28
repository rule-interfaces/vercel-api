import Vercel_Contracts_1
import Vercel_Contracts_19
import Vercel_Contracts_20
public import Vercel_Types

extension Vercel.Path.V1.Project.FeatureFlags {
    public struct SdkKey: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
        package let hashKey: String
    }
}

extension Vercel.Path.V1.Project.FeatureFlags {
    public func sdkKey(_ hashKey: String) -> Vercel.Path.V1.Project.FeatureFlags.SdkKey { .init(contract: contract, idOrName: idOrName, hashKey: hashKey) }
}

extension Vercel.Path.V1.Project.FeatureFlags.SdkKey {
    public func delete(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) {
        try await self.contract.v1.projects.featureFlags.sdkKeys.delete(
            idOrName: self.idOrName,
            hashKey: self.hashKey,
            VercelContracts1.V1.Projects.FeatureFlags.SdkKeys.Request.DeleteQuery(teamId: teamId, slug: slug)
        )
    }
}

public import Vercel_Contracts_1
import Vercel_Contracts_19
import Vercel_Contracts_20
public import Vercel_Types
public import Vercel_Types_1

extension Vercel.Path.V1.Project.FeatureFlags {
    public struct SdkKeys: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
    }
}

extension Vercel.Path.V1.Project.FeatureFlags {
    public var sdkKeys: Vercel.Path.V1.Project.FeatureFlags.SdkKeys { .init(contract: contract, idOrName: idOrName) }
}

extension Vercel.Path.V1.Project.FeatureFlags.SdkKeys {
    public func list(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts1.V1.Projects.FeatureFlags.SdkKeys.Reply.List {
        try await self.contract.v1.projects.featureFlags.sdkKeys.list(idOrName: self.idOrName, VercelContracts1.V1.Projects.FeatureFlags.SdkKeys.Request.ListQuery(teamId: teamId, slug: slug))
    }

    public func replace(
        _ query: VercelContracts1.V1.Projects.FeatureFlags.SdkKeys.Request.ReplaceQuery,
        _ request: VercelContracts1.V1.Projects.FeatureFlags.SdkKeys.Request.Replace
    ) async throws(Vercel.Failure) -> Vercel.FlagsSdkKeyWithSecrets {
        try await self.contract.v1.projects.featureFlags.sdkKeys.replace(idOrName: self.idOrName, query, request)
    }
}

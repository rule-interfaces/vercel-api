public import Vercel_Contracts_2
import Vercel_Contracts_7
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
    public func list(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts2.V1.Projects.FeatureFlags.SdkKeys.Reply.List {
        try await self.contract.v1.projects.featureFlags.sdkKeys.list(idOrName: self.idOrName, VercelContracts2.V1.Projects.FeatureFlags.SdkKeys.Request.ListQuery(teamId: teamId, slug: slug))
    }

    public func replace(environment: String, teamId: String? = nil, slug: String? = nil, label: String? = nil) async throws(Vercel.Failure) -> Vercel.FlagsSdkKeyWithSecrets {
        try await self.contract.v1.projects.featureFlags.sdkKeys.replace(
            idOrName: self.idOrName,
            VercelContracts2.V1.Projects.FeatureFlags.SdkKeys.Request.ReplaceQuery(teamId: teamId, slug: slug),
            VercelContracts2.V1.Projects.FeatureFlags.SdkKeys.Request.Replace(environment: environment, label: label)
        )
    }
}

public import Vercel_Contracts_2
import Vercel_Contracts_7

extension Vercel.Path.V1.Project.FeatureFlags {
    public struct Connections: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
    }
}

extension Vercel.Path.V1.Project.FeatureFlags {
    public var connections: Vercel.Path.V1.Project.FeatureFlags.Connections { .init(contract: contract, idOrName: idOrName) }
}

extension Vercel.Path.V1.Project.FeatureFlags.Connections {
    public func list(
        role: VercelContracts2.V1.Projects.FeatureFlags.Connections.Request.ListQuery.Role? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts2.V1.Projects.FeatureFlags.Connections.Reply.List {
        try await self.contract.v1.projects.featureFlags.connections.list(
            idOrName: self.idOrName,
            VercelContracts2.V1.Projects.FeatureFlags.Connections.Request.ListQuery(role: role, teamId: teamId, slug: slug)
        )
    }

    public func replace(consumerProjectId: String, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts2.V1.Projects.FeatureFlags.Connections.Reply.Replace {
        try await self.contract.v1.projects.featureFlags.connections.replace(
            idOrName: self.idOrName,
            VercelContracts2.V1.Projects.FeatureFlags.Connections.Request.ReplaceQuery(teamId: teamId, slug: slug),
            VercelContracts2.V1.Projects.FeatureFlags.Connections.Request.Replace(consumerProjectId: consumerProjectId)
        )
    }
}

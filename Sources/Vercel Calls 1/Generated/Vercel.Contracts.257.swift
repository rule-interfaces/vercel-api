import Vercel_Contracts_1
import Vercel_Contracts_19
import Vercel_Contracts_20
public import Vercel_Types

extension Vercel.Path.V1.Project.FeatureFlags {
    public struct Connection: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
        package let consumerProjectId: String
    }
}

extension Vercel.Path.V1.Project.FeatureFlags {
    public func connection(_ consumerProjectId: String) -> Vercel.Path.V1.Project.FeatureFlags.Connection { .init(contract: contract, idOrName: idOrName, consumerProjectId: consumerProjectId) }
}

extension Vercel.Path.V1.Project.FeatureFlags.Connection {
    public func delete(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) {
        try await self.contract.v1.projects.featureFlags.connections.delete(
            idOrName: self.idOrName,
            consumerProjectId: self.consumerProjectId,
            VercelContracts1.V1.Projects.FeatureFlags.Connections.Request.DeleteQuery(teamId: teamId, slug: slug)
        )
    }
}

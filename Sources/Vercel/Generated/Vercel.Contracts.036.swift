public import Vercel_Calls_1
import Vercel_Contracts_20
public import Vercel_Contracts_6
public import Vercel_Types

extension Vercel.Path.V1.GlobalConfigStep {
    public struct Backups: Sendable {
        package let contract: VercelContracts.API
        package let edgeConfigId: String
    }
}

extension Vercel.Path.V1.GlobalConfigStep {
    public var backups: Vercel.Path.V1.GlobalConfigStep.Backups { .init(contract: contract, edgeConfigId: edgeConfigId) }
}

extension Vercel.Path.V1.GlobalConfigStep.Backups {
    public func list(
        next: String? = nil,
        limit: Double? = nil,
        metadata: String? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts6.V1.GlobalConfig.Backups.Reply.List {
        try await self.contract.v1.globalConfig.backups.list(
            edgeConfigId: self.edgeConfigId,
            VercelContracts6.V1.GlobalConfig.Backups.Request.ListQuery(next: next, limit: limit, metadata: metadata, teamId: teamId, slug: slug)
        )
    }
}

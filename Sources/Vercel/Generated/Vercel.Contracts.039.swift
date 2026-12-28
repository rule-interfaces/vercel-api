public import Vercel_Calls_1
import Vercel_Contracts_20
public import Vercel_Contracts_6
public import Vercel_Types

extension Vercel.Path.V1.GlobalConfigStep {
    public struct Backup: Sendable {
        package let contract: VercelContracts.API
        package let edgeConfigId: String
        package let edgeConfigBackupVersionId: String
    }
}

extension Vercel.Path.V1.GlobalConfigStep {
    public func backup(_ edgeConfigBackupVersionId: String) -> Vercel.Path.V1.GlobalConfigStep.Backup {
        .init(contract: contract, edgeConfigId: edgeConfigId, edgeConfigBackupVersionId: edgeConfigBackupVersionId)
    }
}

extension Vercel.Path.V1.GlobalConfigStep.Backup {
    public func get(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts6.V1.GlobalConfig.Backups.Reply.Get {
        try await self.contract.v1.globalConfig.backups.get(
            edgeConfigId: self.edgeConfigId,
            edgeConfigBackupVersionId: self.edgeConfigBackupVersionId,
            VercelContracts6.V1.GlobalConfig.Backups.Request.GetQuery(teamId: teamId, slug: slug)
        )
    }

    public func restore(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts6.V1.GlobalConfig.Backups.Reply.Restore {
        try await self.contract.v1.globalConfig.backups.restore(
            edgeConfigId: self.edgeConfigId,
            edgeConfigBackupVersionId: self.edgeConfigBackupVersionId,
            VercelContracts6.V1.GlobalConfig.Backups.Request.RestoreQuery(teamId: teamId, slug: slug)
        )
    }
}

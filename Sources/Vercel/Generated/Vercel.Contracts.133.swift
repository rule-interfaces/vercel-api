public import Vercel_Calls_1
import Vercel_Contracts_5
public import Vercel_Types_3

extension Vercel.Path.V2.Sandboxes {
    public struct Snapshot: Sendable {
        package let contract: VercelContracts.API
        package let snapshotId: String
    }
}

extension Vercel.Path.V2.Sandboxes {
    public func snapshot(_ snapshotId: String) -> Vercel.Path.V2.Sandboxes.Snapshot { .init(contract: contract, snapshotId: snapshotId) }
}

extension Vercel.Path.V2.Sandboxes.Snapshot {
    public func get(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> Vercel.GetSessionSnapshotReply {
        try await self.contract.v2.sandboxes.snapshots.get(snapshotId: self.snapshotId, VercelContracts5.V2.Sandboxes.Snapshots.Request.GetQuery(teamId: teamId, slug: slug))
    }

    public func delete(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> Vercel.GetSessionSnapshotReply {
        try await self.contract.v2.sandboxes.snapshots.delete(snapshotId: self.snapshotId, VercelContracts5.V2.Sandboxes.Snapshots.Request.DeleteQuery(teamId: teamId, slug: slug))
    }
}

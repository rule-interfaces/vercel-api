public import Vercel_Calls_1
import Vercel_Contracts_20
public import Vercel_Contracts_5
public import Vercel_Types

extension Vercel.Path.V1.Drive {
    public struct Snapshot: Sendable {
        package let contract: VercelContracts.API
        package let name: String
        package let snapshotName: String
    }
}

extension Vercel.Path.V1.Drive {
    public func snapshot(_ snapshotName: String) -> Vercel.Path.V1.Drive.Snapshot { .init(contract: contract, name: name, snapshotName: snapshotName) }
}

extension Vercel.Path.V1.Drive.Snapshot {
    public func fork(
        _ query: VercelContracts5.V1.Drives.Snapshots.Request.ForkQuery,
        _ request: VercelContracts5.V1.Drives.Snapshots.Request.Fork
    ) async throws(Vercel.Failure) -> VercelContracts5.V1.Drives.Snapshots.Reply.Fork {
        try await self.contract.v1.drives.snapshots.fork(name: self.name, snapshotName: self.snapshotName, query, request)
    }

    public func get(projectId: String? = nil, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts5.V1.Drives.Snapshots.Reply.Get {
        try await self.contract.v1.drives.snapshots.get(
            name: self.name,
            snapshotName: self.snapshotName,
            VercelContracts5.V1.Drives.Snapshots.Request.GetQuery(projectId: projectId, teamId: teamId, slug: slug)
        )
    }

    public func delete(projectId: String? = nil, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts5.V1.Drives.Snapshots.Reply.Delete {
        try await self.contract.v1.drives.snapshots.delete(
            name: self.name,
            snapshotName: self.snapshotName,
            VercelContracts5.V1.Drives.Snapshots.Request.DeleteQuery(projectId: projectId, teamId: teamId, slug: slug)
        )
    }
}

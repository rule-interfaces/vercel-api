public import Vercel_Calls_1
import Vercel_Contracts_3
import Vercel_Contracts_7
public import Vercel_Types_3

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
    public func fork(name: String, projectId: String? = nil, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> Vercel.GetDriveV1Reply {
        try await self.contract.v1.drives.snapshots.fork(
            name: self.name,
            snapshotName: self.snapshotName,
            VercelContracts3.V1.Drives.Snapshots.Request.ForkQuery(projectId: projectId, teamId: teamId, slug: slug),
            VercelContracts3.V1.Drives.Snapshots.Request.Fork(name: name)
        )
    }

    public func get(projectId: String? = nil, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> Vercel.CreateDriveSnapshotReply {
        try await self.contract.v1.drives.snapshots.get(
            name: self.name,
            snapshotName: self.snapshotName,
            VercelContracts3.V1.Drives.Snapshots.Request.GetQuery(projectId: projectId, teamId: teamId, slug: slug)
        )
    }

    public func delete(projectId: String? = nil, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> Vercel.CreateDriveSnapshotReply {
        try await self.contract.v1.drives.snapshots.delete(
            name: self.name,
            snapshotName: self.snapshotName,
            VercelContracts3.V1.Drives.Snapshots.Request.DeleteQuery(projectId: projectId, teamId: teamId, slug: slug)
        )
    }
}

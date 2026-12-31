public import Vercel_Calls_1
public import Vercel_Contracts_3
import Vercel_Contracts_7

extension Vercel.Path.V1.Drive.Fs {
    public struct Batch: Sendable {
        package let contract: VercelContracts.API
        package let name: String
    }
}

extension Vercel.Path.V1.Drive.Fs {
    public var batch: Vercel.Path.V1.Drive.Fs.Batch { .init(contract: contract, name: name) }
}

extension Vercel.Path.V1.Drive.Fs.Batch {
    public func create(
        ops: [VercelContracts3.V1.Drives.Fs.Batch.Request.Create.Ops],
        projectId: String? = nil,
        teamId: String? = nil,
        slug: String? = nil,
        ifRevision: String? = nil,
        flush: Bool? = nil
    ) async throws(Vercel.Failure) -> VercelContracts3.V1.Drives.Fs.Batch.Reply.Create {
        try await self.contract.v1.drives.fs.batch.create(
            name: self.name,
            VercelContracts3.V1.Drives.Fs.Batch.Request.CreateQuery(projectId: projectId, teamId: teamId, slug: slug),
            VercelContracts3.V1.Drives.Fs.Batch.Request.Create(ops: ops, ifRevision: ifRevision, flush: flush)
        )
    }
}

public import JSON
public import Vercel_Calls_1
import Vercel_Contracts_3
import Vercel_Contracts_7

extension Vercel.Path.V1.Drive.Fs {
    public struct Rename: Sendable {
        package let contract: VercelContracts.API
        package let name: String
    }
}

extension Vercel.Path.V1.Drive.Fs {
    public var rename: Vercel.Path.V1.Drive.Fs.Rename { .init(contract: contract, name: name) }
}

extension Vercel.Path.V1.Drive.Fs.Rename {
    public func create(from: String, to: String, projectId: String? = nil, teamId: String? = nil, slug: String? = nil, ifRevision: String? = nil) async throws(Vercel.Failure) -> JSON {
        try await self.contract.v1.drives.fs.rename.create(
            name: self.name,
            VercelContracts3.V1.Drives.Fs.Rename.Request.CreateQuery(projectId: projectId, teamId: teamId, slug: slug),
            VercelContracts3.V1.Drives.Fs.Rename.Request.Create(from: from, to: to, ifRevision: ifRevision)
        )
    }
}

public import JSON
public import Vercel_Calls_1
import Vercel_Contracts_3
import Vercel_Contracts_7

extension Vercel.Path.V1.Drive.Fs {
    public struct Rm: Sendable {
        package let contract: VercelContracts.API
        package let name: String
    }
}

extension Vercel.Path.V1.Drive.Fs {
    public var rm: Vercel.Path.V1.Drive.Fs.Rm { .init(contract: contract, name: name) }
}

extension Vercel.Path.V1.Drive.Fs.Rm {
    public func create(path: String, projectId: String? = nil, teamId: String? = nil, slug: String? = nil, recursive: Bool? = nil, ifRevision: String? = nil) async throws(Vercel.Failure) -> JSON {
        try await self.contract.v1.drives.fs.rm.create(
            name: self.name,
            VercelContracts3.V1.Drives.Fs.Rm.Request.CreateQuery(projectId: projectId, teamId: teamId, slug: slug),
            VercelContracts3.V1.Drives.Fs.Rm.Request.Create(path: path, recursive: recursive, ifRevision: ifRevision)
        )
    }
}

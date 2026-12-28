public import Vercel_Calls_1
import Vercel_Contracts_20
public import Vercel_Contracts_5
public import Vercel_Types

extension Vercel.Path.V1.Drive.Fs {
    public struct Stat: Sendable {
        package let contract: VercelContracts.API
        package let name: String
    }
}

extension Vercel.Path.V1.Drive.Fs {
    public var stat: Vercel.Path.V1.Drive.Fs.Stat { .init(contract: contract, name: name) }
}

extension Vercel.Path.V1.Drive.Fs.Stat {
    public func get(
        path: String,
        projectId: String? = nil,
        ref: String? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts5.V1.Drives.Fs.Stat.Reply.Get {
        try await self.contract.v1.drives.fs.stat.get(name: self.name, VercelContracts5.V1.Drives.Fs.Stat.Request.GetQuery(path: path, projectId: projectId, ref: ref, teamId: teamId, slug: slug))
    }
}

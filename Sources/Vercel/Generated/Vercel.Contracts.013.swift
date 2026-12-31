public import Vercel_Calls_1
public import Vercel_Contracts_3
import Vercel_Contracts_7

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
    ) async throws(Vercel.Failure) -> VercelContracts3.V1.Drives.Fs.Stat.Reply.Get {
        try await self.contract.v1.drives.fs.stat.get(name: self.name, VercelContracts3.V1.Drives.Fs.Stat.Request.GetQuery(path: path, projectId: projectId, ref: ref, teamId: teamId, slug: slug))
    }
}

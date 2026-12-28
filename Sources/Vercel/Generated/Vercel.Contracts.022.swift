public import Vercel_Calls_1
import Vercel_Contracts_20
public import Vercel_Contracts_5
public import Vercel_Types

extension Vercel.Path.V1.Drive.Fs {
    public struct Flush: Sendable {
        package let contract: VercelContracts.API
        package let name: String
    }
}

extension Vercel.Path.V1.Drive.Fs {
    public var flush: Vercel.Path.V1.Drive.Fs.Flush { .init(contract: contract, name: name) }
}

extension Vercel.Path.V1.Drive.Fs.Flush {
    public func create(projectId: String? = nil, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts5.V1.Drives.Fs.Flush.Reply.Create {
        try await self.contract.v1.drives.fs.flush.create(name: self.name, VercelContracts5.V1.Drives.Fs.Flush.Request.CreateQuery(projectId: projectId, teamId: teamId, slug: slug))
    }
}

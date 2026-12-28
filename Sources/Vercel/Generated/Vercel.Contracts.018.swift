public import Vercel_Calls_1
import Vercel_Contracts_20
public import Vercel_Contracts_5
public import Vercel_Types

extension Vercel.Path.V1.Drive.Fs {
    public struct Capabilities: Sendable {
        package let contract: VercelContracts.API
        package let name: String
    }
}

extension Vercel.Path.V1.Drive.Fs {
    public var capabilities: Vercel.Path.V1.Drive.Fs.Capabilities { .init(contract: contract, name: name) }
}

extension Vercel.Path.V1.Drive.Fs.Capabilities {
    public func get(projectId: String? = nil, ref: String? = nil, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts5.V1.Drives.Fs.Capabilities.Reply.Get {
        try await self.contract.v1.drives.fs.capabilities.get(name: self.name, VercelContracts5.V1.Drives.Fs.Capabilities.Request.GetQuery(projectId: projectId, ref: ref, teamId: teamId, slug: slug))
    }
}

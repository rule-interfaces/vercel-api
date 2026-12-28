public import Byte
public import HTTP
public import HTTP_Router_Reply
public import Vercel_Calls_1
import Vercel_Contracts_20
import Vercel_Contracts_5
public import Vercel_Types

extension Vercel.Path.V1.Drive.Fs {
    public struct Read: Sendable {
        package let contract: VercelContracts.API
        package let name: String
    }
}

extension Vercel.Path.V1.Drive.Fs {
    public var read: Vercel.Path.V1.Drive.Fs.Read { .init(contract: contract, name: name) }
}

extension Vercel.Path.V1.Drive.Fs.Read {
    public func get(path: String, projectId: String? = nil, ref: String? = nil, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> [Byte] {
        try await self.contract.v1.drives.fs.read.get(name: self.name, VercelContracts5.V1.Drives.Fs.Read.Request.GetQuery(path: path, projectId: projectId, ref: ref, teamId: teamId, slug: slug)).body
    }

    public func getReply(
        path: String,
        projectId: String? = nil,
        ref: String? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, [Byte]> {
        try await self.contract.v1.drives.fs.read.get(name: self.name, VercelContracts5.V1.Drives.Fs.Read.Request.GetQuery(path: path, projectId: projectId, ref: ref, teamId: teamId, slug: slug))
    }
}

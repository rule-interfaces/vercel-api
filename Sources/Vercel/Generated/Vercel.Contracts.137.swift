public import Byte
public import Vercel_Calls_1
import Vercel_Contracts_5

extension Vercel.Path.V2.Sandboxes.Session.Fs {
    public struct Read: Sendable {
        package let contract: VercelContracts.API
        package let sessionId: String
    }
}

extension Vercel.Path.V2.Sandboxes.Session.Fs {
    public var read: Vercel.Path.V2.Sandboxes.Session.Fs.Read { .init(contract: contract, sessionId: sessionId) }
}

extension Vercel.Path.V2.Sandboxes.Session.Fs.Read {
    public func create(path: String, teamId: String? = nil, slug: String? = nil, cwd: String? = nil) async throws(Vercel.Failure) -> [Byte] {
        try await self.contract.v2.sandboxes.sessions.fs.read.create(
            sessionId: self.sessionId,
            VercelContracts5.V2.Sandboxes.Sessions.Fs.Read.Request.CreateQuery(teamId: teamId, slug: slug),
            VercelContracts5.V2.Sandboxes.Sessions.Fs.Read.Request.Create(path: path, cwd: cwd)
        )
    }
}

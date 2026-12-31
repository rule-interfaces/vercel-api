public import JSON
public import Vercel_Calls_1
import Vercel_Contracts_5

extension Vercel.Path.V2.Sandboxes.Session.Fs {
    public struct Write: Sendable {
        package let contract: VercelContracts.API
        package let sessionId: String
    }
}

extension Vercel.Path.V2.Sandboxes.Session.Fs {
    public var write: Vercel.Path.V2.Sandboxes.Session.Fs.Write { .init(contract: contract, sessionId: sessionId) }
}

extension Vercel.Path.V2.Sandboxes.Session.Fs.Write {
    public func create(teamId: String? = nil, slug: String? = nil, xCwd: String? = nil) async throws(Vercel.Failure) -> JSON {
        try await self.contract.v2.sandboxes.sessions.fs.write.create(
            sessionId: self.sessionId,
            VercelContracts5.V2.Sandboxes.Sessions.Fs.Write.Request.CreateQuery(teamId: teamId, slug: slug),
            VercelContracts5.V2.Sandboxes.Sessions.Fs.Write.Request.CreateHeaders(xCwd: xCwd)
        )
    }
}

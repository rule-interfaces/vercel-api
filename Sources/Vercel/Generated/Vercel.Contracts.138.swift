public import JSON
public import Vercel_Calls_1
import Vercel_Contracts_5

extension Vercel.Path.V2.Sandboxes.Session.Fs {
    public struct Mkdir: Sendable {
        package let contract: VercelContracts.API
        package let sessionId: String
    }
}

extension Vercel.Path.V2.Sandboxes.Session.Fs {
    public var mkdir: Vercel.Path.V2.Sandboxes.Session.Fs.Mkdir { .init(contract: contract, sessionId: sessionId) }
}

extension Vercel.Path.V2.Sandboxes.Session.Fs.Mkdir {
    public func create(path: String, teamId: String? = nil, slug: String? = nil, cwd: String? = nil, recursive: Bool? = nil) async throws(Vercel.Failure) -> JSON {
        try await self.contract.v2.sandboxes.sessions.fs.mkdir.create(
            sessionId: self.sessionId,
            VercelContracts5.V2.Sandboxes.Sessions.Fs.Mkdir.Request.CreateQuery(teamId: teamId, slug: slug),
            VercelContracts5.V2.Sandboxes.Sessions.Fs.Mkdir.Request.Create(path: path, cwd: cwd, recursive: recursive)
        )
    }
}

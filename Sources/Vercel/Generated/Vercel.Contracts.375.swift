public import JSON
public import Vercel_Contracts_5
public import Vercel_Types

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
    public func create(
        _ query: VercelContracts5.V2.Sandboxes.Sessions.Fs.Mkdir.Request.CreateQuery,
        _ request: VercelContracts5.V2.Sandboxes.Sessions.Fs.Mkdir.Request.Create
    ) async throws(Vercel.Failure) -> JSON {
        try await self.contract.v2.sandboxes.sessions.fs.mkdir.create(sessionId: self.sessionId, query, request)
    }
}

public import HTTP
public import HTTP_Router_Stream
public import Vercel_Calls_1
import Vercel_Contracts_18
public import Vercel_Contracts_9
public import Vercel_Types

extension Vercel.Path.V2.Sandboxes.Session {
    public struct Cmd: Sendable {
        package let contract: VercelContracts.API
        package let sessionId: String
    }
}

extension Vercel.Path.V2.Sandboxes.Session {
    public var cmd: Vercel.Path.V2.Sandboxes.Session.Cmd { .init(contract: contract, sessionId: sessionId) }
}

extension Vercel.Path.V2.Sandboxes.Session.Cmd {
    public func get(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts9.V2.Sandboxes.Sessions.Cmd.Reply.GetSessionIdQuery {
        try await self.contract.v2.sandboxes.sessions.cmd.get(sessionId: self.sessionId, VercelContracts9.V2.Sandboxes.Sessions.Cmd.Request.GetSessionIdQuery(teamId: teamId, slug: slug))
    }

    public func create(
        _ query: VercelContracts9.V2.Sandboxes.Sessions.Cmd.Request.CreateQuery,
        _ request: VercelContracts9.V2.Sandboxes.Sessions.Cmd.Request.Create
    ) async throws(Vercel.Failure) -> VercelContracts9.V2.Sandboxes.Sessions.Cmd.Reply.Create {
        try await self.contract.v2.sandboxes.sessions.cmd.create(sessionId: self.sessionId, query, request)
    }

    public func createStream(
        _ query: VercelContracts9.V2.Sandboxes.Sessions.Cmd.Request.CreateQuery,
        _ request: VercelContracts9.V2.Sandboxes.Sessions.Cmd.Request.Create
    ) async throws(Vercel.Failure) -> HTTP.Stream<VercelContracts9.V2.Sandboxes.Sessions.Cmd.Reply.CreateStream, Vercel.Failure> {
        try await self.contract.v2.sandboxes.sessions.cmd.createStream(sessionId: self.sessionId, query, request)
    }
}

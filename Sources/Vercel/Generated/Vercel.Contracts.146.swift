public import Vercel_Calls_1
import Vercel_Contracts_18
public import Vercel_Contracts_9
public import Vercel_Types

extension Vercel.Path.V2.Sandboxes.Session {
    public struct CmdStep: Sendable {
        package let contract: VercelContracts.API
        package let sessionId: String
        package let cmdId: String
    }
}

extension Vercel.Path.V2.Sandboxes.Session {
    public func cmd(_ cmdId: String) -> Vercel.Path.V2.Sandboxes.Session.CmdStep { .init(contract: contract, sessionId: sessionId, cmdId: cmdId) }
}

extension Vercel.Path.V2.Sandboxes.Session.CmdStep {
    public func get(
        wait: VercelContracts9.V2.Sandboxes.Sessions.Cmd.Request.GetSessionIdCmdIdQuery.Wait? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts9.V2.Sandboxes.Sessions.Cmd.Reply.GetSessionIdCmdId {
        try await self.contract.v2.sandboxes.sessions.cmd.get(
            sessionId: self.sessionId,
            cmdId: self.cmdId,
            VercelContracts9.V2.Sandboxes.Sessions.Cmd.Request.GetSessionIdCmdIdQuery(wait: wait, teamId: teamId, slug: slug)
        )
    }

    public func kill(
        _ query: VercelContracts9.V2.Sandboxes.Sessions.Cmd.Request.KillQuery,
        _ request: VercelContracts9.V2.Sandboxes.Sessions.Cmd.Request.Kill
    ) async throws(Vercel.Failure) -> VercelContracts9.V2.Sandboxes.Sessions.Cmd.Reply.Kill {
        try await self.contract.v2.sandboxes.sessions.cmd.kill(sessionId: self.sessionId, cmdId: self.cmdId, query, request)
    }

    public func stdin(
        _ query: VercelContracts9.V2.Sandboxes.Sessions.Cmd.Request.StdinQuery,
        _ request: VercelContracts9.V2.Sandboxes.Sessions.Cmd.Request.Stdin
    ) async throws(Vercel.Failure) -> VercelContracts9.V2.Sandboxes.Sessions.Cmd.Reply.Stdin {
        try await self.contract.v2.sandboxes.sessions.cmd.stdin(sessionId: self.sessionId, cmdId: self.cmdId, query, request)
    }
}

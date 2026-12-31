public import Vercel_Calls_1
public import Vercel_Contracts_5
public import Vercel_Types_3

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
        wait: VercelContracts5.V2.Sandboxes.Sessions.Cmd.Request.GetSessionIdCmdIdQuery.Wait? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> Vercel.RunSessionCommandReply {
        try await self.contract.v2.sandboxes.sessions.cmd.get(
            sessionId: self.sessionId,
            cmdId: self.cmdId,
            VercelContracts5.V2.Sandboxes.Sessions.Cmd.Request.GetSessionIdCmdIdQuery(wait: wait, teamId: teamId, slug: slug)
        )
    }

    public func kill(signal: Double, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> Vercel.RunSessionCommandReply {
        try await self.contract.v2.sandboxes.sessions.cmd.kill(
            sessionId: self.sessionId,
            cmdId: self.cmdId,
            VercelContracts5.V2.Sandboxes.Sessions.Cmd.Request.KillQuery(teamId: teamId, slug: slug),
            VercelContracts5.V2.Sandboxes.Sessions.Cmd.Request.Kill(signal: signal)
        )
    }

    public func stdin(
        teamId: String? = nil,
        slug: String? = nil,
        data: String? = nil,
        offset: Int64? = nil,
        close: Bool? = nil
    ) async throws(Vercel.Failure) -> VercelContracts5.V2.Sandboxes.Sessions.Cmd.Reply.Stdin {
        try await self.contract.v2.sandboxes.sessions.cmd.stdin(
            sessionId: self.sessionId,
            cmdId: self.cmdId,
            VercelContracts5.V2.Sandboxes.Sessions.Cmd.Request.StdinQuery(teamId: teamId, slug: slug),
            VercelContracts5.V2.Sandboxes.Sessions.Cmd.Request.Stdin(data: data, offset: offset, close: close)
        )
    }
}

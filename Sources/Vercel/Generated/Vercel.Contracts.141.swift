public import Async_Sequence
public import Byte
public import Vercel_Calls_1
public import Vercel_Contracts_5

extension Vercel.Path.V2.Sandboxes.Session.CmdStep {
    public struct Logs: Sendable {
        package let contract: VercelContracts.API
        package let sessionId: String
        package let cmdId: String
    }
}

extension Vercel.Path.V2.Sandboxes.Session.CmdStep {
    public var logs: Vercel.Path.V2.Sandboxes.Session.CmdStep.Logs { .init(contract: contract, sessionId: sessionId, cmdId: cmdId) }
}

extension Vercel.Path.V2.Sandboxes.Session.CmdStep.Logs {
    public func get(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> [Byte] {
        try await self.contract.v2.sandboxes.sessions.cmd.logs.get(
            sessionId: self.sessionId,
            cmdId: self.cmdId,
            VercelContracts5.V2.Sandboxes.Sessions.Cmd.Logs.Request.GetQuery(teamId: teamId, slug: slug)
        )
    }

    public func getStream(
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> Async::Async.Sequence.Witness<VercelContracts5.V2.Sandboxes.Sessions.Cmd.Logs.Reply.GetStream, Vercel.Failure> {
        try await self.contract.v2.sandboxes.sessions.cmd.logs.getStream(
            sessionId: self.sessionId,
            cmdId: self.cmdId,
            VercelContracts5.V2.Sandboxes.Sessions.Cmd.Logs.Request.GetQuery(teamId: teamId, slug: slug)
        )
    }
}

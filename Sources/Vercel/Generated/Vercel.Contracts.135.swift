public import HTTP
public import HTTP_Router_Interface
public import Vercel_Calls_1
public import Vercel_Contracts_5
public import Vercel_Types_3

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
    public func get(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts5.V2.Sandboxes.Sessions.Cmd.Reply.GetSessionIdQuery {
        try await self.contract.v2.sandboxes.sessions.cmd.get(sessionId: self.sessionId, VercelContracts5.V2.Sandboxes.Sessions.Cmd.Request.GetSessionIdQuery(teamId: teamId, slug: slug))
    }

    public func create(
        command: String,
        teamId: String? = nil,
        slug: String? = nil,
        args: [String]? = nil,
        cwd: String? = nil,
        env: [String: String]? = nil,
        sudo: Bool? = nil,
        logs: Bool? = nil,
        timeout: Int64? = nil,
        attachStdin: Bool? = nil
    ) async throws(Vercel.Failure) -> Vercel.RunSessionCommandReply {
        try await self.contract.v2.sandboxes.sessions.cmd.create(
            sessionId: self.sessionId,
            VercelContracts5.V2.Sandboxes.Sessions.Cmd.Request.CreateQuery(teamId: teamId, slug: slug),
            VercelContracts5.V2.Sandboxes.Sessions.Cmd.Request.Create(command: command, args: args, cwd: cwd, env: env, sudo: sudo, logs: logs, timeout: timeout, attachStdin: attachStdin)
        )
    }

    public func createStream(
        command: String,
        teamId: String? = nil,
        slug: String? = nil,
        args: [String]? = nil,
        cwd: String? = nil,
        env: [String: String]? = nil,
        sudo: Bool? = nil,
        logs: Bool? = nil,
        timeout: Int64? = nil,
        attachStdin: Bool? = nil
    ) async throws(Vercel.Failure) -> HTTP.Stream<VercelContracts5.V2.Sandboxes.Sessions.Cmd.Reply.CreateStream, Vercel.Failure> {
        try await self.contract.v2.sandboxes.sessions.cmd.createStream(
            sessionId: self.sessionId,
            VercelContracts5.V2.Sandboxes.Sessions.Cmd.Request.CreateQuery(teamId: teamId, slug: slug),
            VercelContracts5.V2.Sandboxes.Sessions.Cmd.Request.Create(command: command, args: args, cwd: cwd, env: env, sudo: sudo, logs: logs, timeout: timeout, attachStdin: attachStdin)
        )
    }
}

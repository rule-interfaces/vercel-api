public import Vercel_Calls_1
public import Vercel_Contracts_5

extension Vercel.Path.V2.Sandboxes {
    public struct Session: Sendable {
        package let contract: VercelContracts.API
        package let sessionId: String
    }
}

extension Vercel.Path.V2.Sandboxes {
    public func session(_ sessionId: String) -> Vercel.Path.V2.Sandboxes.Session { .init(contract: contract, sessionId: sessionId) }
}

extension Vercel.Path.V2.Sandboxes.Session {
    public func get(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts5.V2.Sandboxes.Sessions.Reply.Get {
        try await self.contract.v2.sandboxes.sessions.get(sessionId: self.sessionId, VercelContracts5.V2.Sandboxes.Sessions.Request.GetQuery(teamId: teamId, slug: slug))
    }

    public func stop(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts5.V2.Sandboxes.Sessions.Reply.Stop {
        try await self.contract.v2.sandboxes.sessions.stop(sessionId: self.sessionId, VercelContracts5.V2.Sandboxes.Sessions.Request.StopQuery(teamId: teamId, slug: slug))
    }

    public func extendTimeout(duration: Double, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> Vercel.ExtendSessionTimeoutReply {
        try await self.contract.v2.sandboxes.sessions.extendTimeout(
            sessionId: self.sessionId,
            VercelContracts5.V2.Sandboxes.Sessions.Request.ExtendTimeoutQuery(teamId: teamId, slug: slug),
            VercelContracts5.V2.Sandboxes.Sessions.Request.ExtendTimeout(duration: duration)
        )
    }

    public func networkPolicy(
        _ query: VercelContracts5.V2.Sandboxes.Sessions.Request.NetworkPolicyQuery,
        _ request: VercelContracts5.V2.Sandboxes.Sessions.Request.NetworkPolicyBody
    ) async throws(Vercel.Failure) -> Vercel.ExtendSessionTimeoutReply {
        try await self.contract.v2.sandboxes.sessions.networkPolicy(sessionId: self.sessionId, query, request)
    }

    public func snapshot(teamId: String? = nil, slug: String? = nil, expiration: Int64? = nil) async throws(Vercel.Failure) -> Vercel.CreateSandboxesSessionsBySessionIdSnapshotV2Reply {
        try await self.contract.v2.sandboxes.sessions.snapshot(
            sessionId: self.sessionId,
            VercelContracts5.V2.Sandboxes.Sessions.Request.SnapshotQuery(teamId: teamId, slug: slug),
            VercelContracts5.V2.Sandboxes.Sessions.Request.Snapshot(expiration: expiration)
        )
    }
}

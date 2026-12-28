public import Vercel_Calls_1
import Vercel_Contracts_18
public import Vercel_Contracts_9
public import Vercel_Types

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
    public func get(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts9.V2.Sandboxes.Sessions.Reply.Get {
        try await self.contract.v2.sandboxes.sessions.get(sessionId: self.sessionId, VercelContracts9.V2.Sandboxes.Sessions.Request.GetQuery(teamId: teamId, slug: slug))
    }

    public func stop(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts9.V2.Sandboxes.Sessions.Reply.Stop {
        try await self.contract.v2.sandboxes.sessions.stop(sessionId: self.sessionId, VercelContracts9.V2.Sandboxes.Sessions.Request.StopQuery(teamId: teamId, slug: slug))
    }

    public func extendTimeout(
        _ query: VercelContracts9.V2.Sandboxes.Sessions.Request.ExtendTimeoutQuery,
        _ request: VercelContracts9.V2.Sandboxes.Sessions.Request.ExtendTimeout
    ) async throws(Vercel.Failure) -> VercelContracts9.V2.Sandboxes.Sessions.Reply.ExtendTimeout {
        try await self.contract.v2.sandboxes.sessions.extendTimeout(sessionId: self.sessionId, query, request)
    }

    public func networkPolicy(
        _ query: VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyQuery,
        _ request: VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody
    ) async throws(Vercel.Failure) -> VercelContracts9.V2.Sandboxes.Sessions.Reply.NetworkPolicy {
        try await self.contract.v2.sandboxes.sessions.networkPolicy(sessionId: self.sessionId, query, request)
    }

    public func snapshot(
        _ query: VercelContracts9.V2.Sandboxes.Sessions.Request.SnapshotQuery,
        _ request: VercelContracts9.V2.Sandboxes.Sessions.Request.Snapshot
    ) async throws(Vercel.Failure) -> VercelContracts9.V2.Sandboxes.Sessions.Reply.Snapshot {
        try await self.contract.v2.sandboxes.sessions.snapshot(sessionId: self.sessionId, query, request)
    }
}

public import Vercel_Calls_1
import Vercel_Contracts_6

extension Vercel.Path.V3.Sandboxes {
    public struct Session: Sendable {
        package let contract: VercelContracts.API
        package let sessionId: String
    }
}

extension Vercel.Path.V3.Sandboxes {
    public func session(_ sessionId: String) -> Vercel.Path.V3.Sandboxes.Session { .init(contract: contract, sessionId: sessionId) }
}

extension Vercel.Path.V3.Sandboxes.Session {
    public func snapshot(teamId: String? = nil, slug: String? = nil, expiration: Int64? = nil) async throws(Vercel.Failure) -> Vercel.CreateSandboxesSessionsBySessionIdSnapshotV2Reply {
        try await self.contract.v3.sandboxes.sessions.snapshot(
            sessionId: self.sessionId,
            VercelContracts6.V3.Sandboxes.Sessions.Request.SnapshotQuery(teamId: teamId, slug: slug),
            VercelContracts6.V3.Sandboxes.Sessions.Request.Snapshot(expiration: expiration)
        )
    }
}

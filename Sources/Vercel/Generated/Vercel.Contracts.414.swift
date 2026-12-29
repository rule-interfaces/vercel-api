public import Vercel_Contracts_6
public import Vercel_Types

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
    public func snapshot(
        _ query: VercelContracts6.V3.Sandboxes.Sessions.Request.SnapshotQuery,
        _ request: VercelContracts6.V3.Sandboxes.Sessions.Request.Snapshot
    ) async throws(Vercel.Failure) -> Vercel.CreateSandboxesSessionsBySessionIdSnapshotV2Reply {
        try await self.contract.v3.sandboxes.sessions.snapshot(sessionId: self.sessionId, query, request)
    }
}

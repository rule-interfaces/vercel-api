public import Vercel_Calls_1
public import Vercel_Contracts_11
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
        _ query: VercelContracts11.V3.Sandboxes.Sessions.Request.SnapshotQuery,
        _ request: VercelContracts11.V3.Sandboxes.Sessions.Request.Snapshot
    ) async throws(Vercel.Failure) -> VercelContracts11.V3.Sandboxes.Sessions.Reply.Snapshot {
        try await self.contract.v3.sandboxes.sessions.snapshot(sessionId: self.sessionId, query, request)
    }
}

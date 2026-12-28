public import Byte
public import Vercel_Calls_1
import Vercel_Contracts_18
public import Vercel_Contracts_9
public import Vercel_Types

extension Vercel.Path.V2.Sandboxes.Session.Fs {
    public struct Read: Sendable {
        package let contract: VercelContracts.API
        package let sessionId: String
    }
}

extension Vercel.Path.V2.Sandboxes.Session.Fs {
    public var read: Vercel.Path.V2.Sandboxes.Session.Fs.Read { .init(contract: contract, sessionId: sessionId) }
}

extension Vercel.Path.V2.Sandboxes.Session.Fs.Read {
    public func create(
        _ query: VercelContracts9.V2.Sandboxes.Sessions.Fs.Read.Request.CreateQuery,
        _ request: VercelContracts9.V2.Sandboxes.Sessions.Fs.Read.Request.Create
    ) async throws(Vercel.Failure) -> [Byte] {
        try await self.contract.v2.sandboxes.sessions.fs.read.create(sessionId: self.sessionId, query, request)
    }
}

public import Vercel_Calls_1
import Vercel_Contracts_20
public import Vercel_Contracts_5
public import Vercel_Types

extension Vercel.Path.V1 {
    public struct LogDrain: Sendable {
        package let contract: VercelContracts.API
        package let id: String
    }
}

extension Vercel.Path.V1 {
    public func logDrain(_ id: String) -> Vercel.Path.V1.LogDrain { .init(contract: contract, id: id) }
}

extension Vercel.Path.V1.LogDrain {
    public func get(includeSecrets: Bool? = nil, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts5.V1.LogDrains.Reply.Get {
        try await self.contract.v1.logDrains.get(id: self.id, VercelContracts5.V1.LogDrains.Request.GetQuery(includeSecrets: includeSecrets, teamId: teamId, slug: slug))
    }

    public func delete(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) {
        try await self.contract.v1.logDrains.delete(id: self.id, VercelContracts5.V1.LogDrains.Request.DeleteQuery(teamId: teamId, slug: slug))
    }
}

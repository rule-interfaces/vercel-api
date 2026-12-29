import Vercel_Contracts_3
import Vercel_Contracts_7
public import Vercel_Types

extension Vercel.Path.V1.Integrations {
    public struct LogDrain: Sendable {
        package let contract: VercelContracts.API
        package let id: String
    }
}

extension Vercel.Path.V1.Integrations {
    public func logDrain(_ id: String) -> Vercel.Path.V1.Integrations.LogDrain { .init(contract: contract, id: id) }
}

extension Vercel.Path.V1.Integrations.LogDrain {
    public func delete(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) {
        try await self.contract.v1.integrations.logDrains.delete(id: self.id, VercelContracts3.V1.Integrations.LogDrains.Request.DeleteQuery(teamId: teamId, slug: slug))
    }
}

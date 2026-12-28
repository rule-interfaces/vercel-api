public import Vercel_Calls_1
import Vercel_Contracts_20
public import Vercel_Contracts_9
public import Vercel_Types

extension Vercel.Path.V1 {
    public struct Webhook: Sendable {
        package let contract: VercelContracts.API
        package let id: String
    }
}

extension Vercel.Path.V1 {
    public func webhook(_ id: String) -> Vercel.Path.V1.Webhook { .init(contract: contract, id: id) }
}

extension Vercel.Path.V1.Webhook {
    public func get(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts9.V1.Webhooks.Reply.Get {
        try await self.contract.v1.webhooks.get(id: self.id, VercelContracts9.V1.Webhooks.Request.GetQuery(teamId: teamId, slug: slug))
    }

    public func delete(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) {
        try await self.contract.v1.webhooks.delete(id: self.id, VercelContracts9.V1.Webhooks.Request.DeleteQuery(teamId: teamId, slug: slug))
    }
}

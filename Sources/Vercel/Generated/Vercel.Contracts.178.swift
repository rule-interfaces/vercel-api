public import Vercel_Contracts_5
import Vercel_Contracts_7
public import Vercel_Types

extension Vercel.Path.V1 {
    public struct Webhooks: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1 {
    public var webhooks: Vercel.Path.V1.Webhooks { .init(contract: contract) }
}

extension Vercel.Path.V1.Webhooks {
    public func list(projectId: String? = nil, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts5.V1.Webhooks.Reply.List {
        try await self.contract.v1.webhooks.list(VercelContracts5.V1.Webhooks.Request.ListQuery(projectId: projectId, teamId: teamId, slug: slug))
    }

    public func create(
        _ query: VercelContracts5.V1.Webhooks.Request.CreateQuery,
        _ request: VercelContracts5.V1.Webhooks.Request.Create
    ) async throws(Vercel.Failure) -> VercelContracts5.V1.Webhooks.Reply.Create {
        try await self.contract.v1.webhooks.create(query, request)
    }
}

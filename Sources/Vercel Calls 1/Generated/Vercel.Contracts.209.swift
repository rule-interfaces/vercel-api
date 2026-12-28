import Vercel_Contracts_20
public import Vercel_Contracts_9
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
    public func list(projectId: String? = nil, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts9.V1.Webhooks.Reply.List {
        try await self.contract.v1.webhooks.list(VercelContracts9.V1.Webhooks.Request.ListQuery(projectId: projectId, teamId: teamId, slug: slug))
    }

    public func create(
        _ query: VercelContracts9.V1.Webhooks.Request.CreateQuery,
        _ request: VercelContracts9.V1.Webhooks.Request.Create
    ) async throws(Vercel.Failure) -> VercelContracts9.V1.Webhooks.Reply.Create {
        try await self.contract.v1.webhooks.create(query, request)
    }
}

public import Vercel_Calls_1
import Vercel_Contracts_18
public import Vercel_Contracts_9
public import Vercel_Types

extension Vercel.Path.V2.Integrations {
    public struct LogDrains: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V2.Integrations {
    public var logDrains: Vercel.Path.V2.Integrations.LogDrains { .init(contract: contract) }
}

extension Vercel.Path.V2.Integrations.LogDrains {
    public func list(includeSecrets: Bool? = nil, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> [VercelContracts9.V2.Integrations.LogDrains.Reply.List] {
        try await self.contract.v2.integrations.logDrains.list(VercelContracts9.V2.Integrations.LogDrains.Request.ListQuery(includeSecrets: includeSecrets, teamId: teamId, slug: slug))
    }

    public func create(
        _ query: VercelContracts9.V2.Integrations.LogDrains.Request.CreateQuery,
        _ request: VercelContracts9.V2.Integrations.LogDrains.Request.Create
    ) async throws(Vercel.Failure) -> VercelContracts9.V2.Integrations.LogDrains.Reply.Create {
        try await self.contract.v2.integrations.logDrains.create(query, request)
    }
}

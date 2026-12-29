public import Vercel_Contracts_5
public import Vercel_Types
public import Vercel_Types_3

extension Vercel.Path.V2.Integrations {
    public struct LogDrains: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V2.Integrations {
    public var logDrains: Vercel.Path.V2.Integrations.LogDrains { .init(contract: contract) }
}

extension Vercel.Path.V2.Integrations.LogDrains {
    public func list(includeSecrets: Bool? = nil, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> [Vercel.GetIntegrationLogDrainsReply] {
        try await self.contract.v2.integrations.logDrains.list(VercelContracts5.V2.Integrations.LogDrains.Request.ListQuery(includeSecrets: includeSecrets, teamId: teamId, slug: slug))
    }

    public func create(
        _ query: VercelContracts5.V2.Integrations.LogDrains.Request.CreateQuery,
        _ request: VercelContracts5.V2.Integrations.LogDrains.Request.Create
    ) async throws(Vercel.Failure) -> Vercel.GetIntegrationLogDrainsReply {
        try await self.contract.v2.integrations.logDrains.create(query, request)
    }
}

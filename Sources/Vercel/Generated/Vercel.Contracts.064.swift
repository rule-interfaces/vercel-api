public import JSON
public import Vercel_Contracts_2
import Vercel_Contracts_7
public import Vercel_Types

extension Vercel.Path.V1 {
    public struct LogDrains: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1 {
    public var logDrains: Vercel.Path.V1.LogDrains { .init(contract: contract) }
}

extension Vercel.Path.V1.LogDrains {
    public func list(
        projectId: String? = nil,
        projectIdOrName: String? = nil,
        includeSecrets: Bool? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> [VercelContracts2.V1.LogDrains.Reply.List] {
        try await self.contract.v1.logDrains.list(
            VercelContracts2.V1.LogDrains.Request.ListQuery(projectId: projectId, projectIdOrName: projectIdOrName, includeSecrets: includeSecrets, teamId: teamId, slug: slug)
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(_ query: VercelContracts2.V1.LogDrains.Request.CreateQuery, _ request: VercelContracts2.V1.LogDrains.Request.Create) async throws(Vercel.Failure) -> JSON {
        try await self.contract.v1.logDrains.create(query, request)
    }
}

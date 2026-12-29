public import Vercel_Contracts_2
import Vercel_Contracts_7
public import Vercel_Types
public import Vercel_Types_4

extension Vercel.Path.V1 {
    public struct Drains: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1 {
    public var drains: Vercel.Path.V1.Drains { .init(contract: contract) }
}

extension Vercel.Path.V1.Drains {
    public func list(
        projectId: String? = nil,
        includeMetadata: Bool? = nil,
        includeDeliveryStats: Bool? = nil,
        includeSecrets: Bool? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts2.V1.Drains.Reply.List {
        try await self.contract.v1.drains.list(
            VercelContracts2.V1.Drains.Request.ListQuery(
                projectId: projectId,
                includeMetadata: includeMetadata,
                includeDeliveryStats: includeDeliveryStats,
                includeSecrets: includeSecrets,
                teamId: teamId,
                slug: slug
            )
        )
    }

    public func create(_ query: VercelContracts2.V1.Drains.Request.CreateQuery, _ request: VercelContracts2.V1.Drains.Request.Create) async throws(Vercel.Failure) -> Vercel.CreateDrainReply {
        try await self.contract.v1.drains.create(query, request)
    }
}

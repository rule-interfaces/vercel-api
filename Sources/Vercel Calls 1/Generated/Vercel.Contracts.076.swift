public import Vercel_Contracts_2
import Vercel_Contracts_7
public import Vercel_Types_2
public import Vercel_Types_3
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

    public func create(
        name: String,
        projects: VercelContracts2.V1.Drains.Request.Create.Projects,
        schemas: [String: Vercel.Schemas2],
        includeSecrets: Bool? = nil,
        teamId: String? = nil,
        slug: String? = nil,
        projectIds: [String]? = nil,
        filter: VercelContracts2.V1.Drains.Request.Create.Filter? = nil,
        delivery: Vercel.Delivery2? = nil,
        sampling: [Vercel.Sampling2]? = nil,
        transforms: [Vercel.Project3]? = nil,
        source: Vercel.Source3? = nil,
        enableAutoPause: Bool? = nil
    ) async throws(Vercel.Failure) -> Vercel.CreateDrainReply {
        try await self.contract.v1.drains.create(
            VercelContracts2.V1.Drains.Request.CreateQuery(includeSecrets: includeSecrets, teamId: teamId, slug: slug),
            VercelContracts2.V1.Drains.Request.Create(
                name: name,
                projects: projects,
                schemas: schemas,
                projectIds: projectIds,
                filter: filter,
                delivery: delivery,
                sampling: sampling,
                transforms: transforms,
                source: source,
                enableAutoPause: enableAutoPause
            )
        )
    }
}

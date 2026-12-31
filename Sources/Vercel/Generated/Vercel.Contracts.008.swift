public import Vercel_Calls_1
public import Vercel_Contracts_2
import Vercel_Contracts_7
public import Vercel_Types_2
public import Vercel_Types_3
public import Vercel_Types_4

extension Vercel.Path.V1 {
    public struct Drain: Sendable {
        package let contract: VercelContracts.API
        package let id: String
    }
}

extension Vercel.Path.V1 {
    public func drain(_ id: String) -> Vercel.Path.V1.Drain { .init(contract: contract, id: id) }
}

extension Vercel.Path.V1.Drain {
    public func get(
        includeMetadata: Bool? = nil,
        includeDeliveryStats: Bool? = nil,
        includeSecrets: Bool? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> Vercel.Drains {
        try await self.contract.v1.drains.get(
            id: self.id,
            VercelContracts2.V1.Drains.Request.GetQuery(includeMetadata: includeMetadata, includeDeliveryStats: includeDeliveryStats, includeSecrets: includeSecrets, teamId: teamId, slug: slug)
        )
    }

    public func update(
        includeSecrets: Bool? = nil,
        teamId: String? = nil,
        slug: String? = nil,
        name: String? = nil,
        projects: VercelContracts2.V1.Drains.Request.Update.Projects? = nil,
        projectIds: [String]? = nil,
        filter: VercelContracts2.V1.Drains.Request.Update.Filter? = nil,
        schemas: [String: Vercel.Schemas2]? = nil,
        delivery: Vercel.Delivery2? = nil,
        sampling: [Vercel.Sampling2]? = nil,
        transforms: [Vercel.Project3]? = nil,
        status: VercelContracts2.V1.Drains.Request.Update.Status? = nil,
        source: Vercel.Source3? = nil,
        enableAutoPause: Bool? = nil
    ) async throws(Vercel.Failure) -> Vercel.CreateDrainReply {
        try await self.contract.v1.drains.update(
            id: self.id,
            VercelContracts2.V1.Drains.Request.UpdateQuery(includeSecrets: includeSecrets, teamId: teamId, slug: slug),
            VercelContracts2.V1.Drains.Request.Update(
                name: name,
                projects: projects,
                projectIds: projectIds,
                filter: filter,
                schemas: schemas,
                delivery: delivery,
                sampling: sampling,
                transforms: transforms,
                status: status,
                source: source,
                enableAutoPause: enableAutoPause
            )
        )
    }

    public func delete(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) {
        try await self.contract.v1.drains.delete(id: self.id, VercelContracts2.V1.Drains.Request.DeleteQuery(teamId: teamId, slug: slug))
    }
}

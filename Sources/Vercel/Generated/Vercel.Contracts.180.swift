public import Vercel_Calls_1
public import Vercel_Contracts_11
public import Vercel_Types

extension Vercel.Path.V3 {
    public struct Events: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V3 {
    public var events: Vercel.Path.V3.Events { .init(contract: contract) }
}

extension Vercel.Path.V3.Events {
    public func list(
        limit: Double? = nil,
        since: String? = nil,
        until: String? = nil,
        types: String? = nil,
        userId: String? = nil,
        principalId: String? = nil,
        projectIds: String? = nil,
        entityId: String? = nil,
        withPayload: String? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts11.V3.Events.Reply.List {
        try await self.contract.v3.events.list(
            VercelContracts11.V3.Events.Request.ListQuery(
                limit: limit,
                since: since,
                until: until,
                types: types,
                userId: userId,
                principalId: principalId,
                projectIds: projectIds,
                entityId: entityId,
                withPayload: withPayload,
                teamId: teamId,
                slug: slug
            )
        )
    }
}

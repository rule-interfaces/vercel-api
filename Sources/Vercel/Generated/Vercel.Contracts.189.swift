public import HTTP
public import HTTP_Router_Stream
public import Vercel_Calls_1
public import Vercel_Contracts_11
public import Vercel_Types

extension Vercel.Path.V3.Deployment {
    public struct Events: Sendable {
        package let contract: VercelContracts.API
        package let idOrUrl: String
    }
}

extension Vercel.Path.V3.Deployment {
    public var events: Vercel.Path.V3.Deployment.Events { .init(contract: contract, idOrUrl: idOrUrl) }
}

extension Vercel.Path.V3.Deployment.Events {
    public func list(
        direction: VercelContracts11.V3.Deployments.Events.Request.ListQuery.Direction? = nil,
        limit: Double? = nil,
        name: String? = nil,
        since: Double? = nil,
        until: Double? = nil,
        statusCode: VercelContracts11.V3.Deployments.Events.Request.ListQuery.StatusCode? = nil,
        delimiter: Double? = nil,
        builds: Double? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> [VercelContracts11.V3.Deployments.Events.Reply.List] {
        try await self.contract.v3.deployments.events.list(
            idOrUrl: self.idOrUrl,
            VercelContracts11.V3.Deployments.Events.Request.ListQuery(
                direction: direction,
                limit: limit,
                name: name,
                since: since,
                until: until,
                statusCode: statusCode,
                delimiter: delimiter,
                builds: builds,
                teamId: teamId,
                slug: slug
            )
        )
    }

    public func listStream(
        direction: VercelContracts11.V3.Deployments.Events.Request.ListQuery.Direction? = nil,
        limit: Double? = nil,
        name: String? = nil,
        since: Double? = nil,
        until: Double? = nil,
        statusCode: VercelContracts11.V3.Deployments.Events.Request.ListQuery.StatusCode? = nil,
        delimiter: Double? = nil,
        builds: Double? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> HTTP.Stream<VercelContracts11.V3.Deployments.Events.Reply.ListStream, Vercel.Failure> {
        try await self.contract.v3.deployments.events.listStream(
            idOrUrl: self.idOrUrl,
            VercelContracts11.V3.Deployments.Events.Request.ListQuery(
                direction: direction,
                limit: limit,
                name: name,
                since: since,
                until: until,
                statusCode: statusCode,
                delimiter: delimiter,
                builds: builds,
                teamId: teamId,
                slug: slug
            )
        )
    }
}

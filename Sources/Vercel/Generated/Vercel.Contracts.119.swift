public import Vercel_Calls_1
import Vercel_Contracts_18
public import Vercel_Contracts_9
public import Vercel_Types

extension Vercel.Path.V2.Connect {
    public struct Connectors: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V2.Connect {
    public var connectors: Vercel.Path.V2.Connect.Connectors { .init(contract: contract) }
}

extension Vercel.Path.V2.Connect.Connectors {
    public func list(
        limit: Int64? = nil,
        cursor: String? = nil,
        projectId: String? = nil,
        search: String? = nil,
        type: String? = nil,
        service: String? = nil,
        sort: VercelContracts9.V2.Connect.Connectors.Request.ListQuery.Sort? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> Vercel.ConnectConnectorList {
        try await self.contract.v2.connect.connectors.list(
            VercelContracts9.V2.Connect.Connectors.Request.ListQuery(
                limit: limit,
                cursor: cursor,
                projectId: projectId,
                search: search,
                type: type,
                service: service,
                sort: sort,
                teamId: teamId,
                slug: slug
            )
        )
    }
}

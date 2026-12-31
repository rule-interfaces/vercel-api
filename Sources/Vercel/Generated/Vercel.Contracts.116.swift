public import Vercel_Calls_1
import Vercel_Contracts_5
public import Vercel_Types_4

extension Vercel.Path.V2.Connect.Connector {
    public struct Projects: Sendable {
        package let contract: VercelContracts.API
        package let connector: String
    }
}

extension Vercel.Path.V2.Connect.Connector {
    public var projects: Vercel.Path.V2.Connect.Connector.Projects { .init(contract: contract, connector: connector) }
}

extension Vercel.Path.V2.Connect.Connector.Projects {
    public func list(limit: Int64? = nil, cursor: String? = nil, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> Vercel.ConnectConnectorProjectConnectionList {
        try await self.contract.v2.connect.connectors.projects.list(
            connector: self.connector,
            VercelContracts5.V2.Connect.Connectors.Projects.Request.ListQuery(limit: limit, cursor: cursor, teamId: teamId, slug: slug)
        )
    }
}

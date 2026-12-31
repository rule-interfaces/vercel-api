public import Vercel_Calls_1
import Vercel_Contracts_5
public import Vercel_Types_4

extension Vercel.Path.V2.Connect.Project {
    public struct Connectors: Sendable {
        package let contract: VercelContracts.API
        package let projectId: String
    }
}

extension Vercel.Path.V2.Connect.Project {
    public var connectors: Vercel.Path.V2.Connect.Project.Connectors { .init(contract: contract, projectId: projectId) }
}

extension Vercel.Path.V2.Connect.Project.Connectors {
    public func list(limit: Int64? = nil, cursor: String? = nil, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> Vercel.ConnectProjectConnectorConnectionList {
        try await self.contract.v2.connect.projects.connectors.list(
            projectId: self.projectId,
            VercelContracts5.V2.Connect.Projects.Connectors.Request.ListQuery(limit: limit, cursor: cursor, teamId: teamId, slug: slug)
        )
    }
}

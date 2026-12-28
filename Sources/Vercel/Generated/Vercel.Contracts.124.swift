public import Vercel_Calls_1
import Vercel_Contracts_18
import Vercel_Contracts_9
public import Vercel_Types
public import Vercel_Types_2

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
            VercelContracts9.V2.Connect.Projects.Connectors.Request.ListQuery(limit: limit, cursor: cursor, teamId: teamId, slug: slug)
        )
    }
}

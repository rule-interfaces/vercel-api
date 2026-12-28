import Vercel_Contracts_20
import Vercel_Contracts_4
public import Vercel_Types

extension Vercel.Path.V1.Connect.Connector.Project {
    public struct Environment: Sendable {
        package let contract: VercelContracts.API
        package let connector: String
        package let projectId: String
        package let environment: String
    }
}

extension Vercel.Path.V1.Connect.Connector.Project {
    public func environment(_ environment: String) -> Vercel.Path.V1.Connect.Connector.Project.Environment {
        .init(contract: contract, connector: connector, projectId: projectId, environment: environment)
    }
}

extension Vercel.Path.V1.Connect.Connector.Project.Environment {
    public func delete(slug: String? = nil, teamId: String? = nil) async throws(Vercel.Failure) {
        try await self.contract.v1.connect.connectors.projects.environments.delete(
            connector: self.connector,
            projectId: self.projectId,
            environment: self.environment,
            VercelContracts4.V1.Connect.Connectors.Projects.Environments.Request.DeleteQuery(slug: slug, teamId: teamId)
        )
    }
}

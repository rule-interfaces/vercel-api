public import Vercel_Contracts_1
import Vercel_Contracts_7
public import Vercel_Types_3

extension Vercel.Path.V1.Connect.Connector {
    public struct Project: Sendable {
        package let contract: VercelContracts.API
        package let connector: String
        package let projectId: String
    }
}

extension Vercel.Path.V1.Connect.Connector {
    public func project(_ projectId: String) -> Vercel.Path.V1.Connect.Connector.Project { .init(contract: contract, connector: connector, projectId: projectId) }
}

extension Vercel.Path.V1.Connect.Connector.Project {
    public func get(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> Vercel.ConnectProjectConnection {
        try await self.contract.v1.connect.connectors.projects.get(
            connector: self.connector,
            projectId: self.projectId,
            VercelContracts1.V1.Connect.Connectors.Projects.Request.GetQuery(teamId: teamId, slug: slug)
        )
    }

    public func update(
        environments: [VercelContracts1.V1.Connect.Connectors.Projects.Request.Update.Environments],
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> Vercel.ConnectProjectConnection {
        try await self.contract.v1.connect.connectors.projects.update(
            connector: self.connector,
            projectId: self.projectId,
            VercelContracts1.V1.Connect.Connectors.Projects.Request.UpdateQuery(teamId: teamId, slug: slug),
            VercelContracts1.V1.Connect.Connectors.Projects.Request.Update(environments: environments)
        )
    }

    public func delete(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) {
        try await self.contract.v1.connect.connectors.projects.delete(
            connector: self.connector,
            projectId: self.projectId,
            VercelContracts1.V1.Connect.Connectors.Projects.Request.DeleteQuery(teamId: teamId, slug: slug)
        )
    }
}

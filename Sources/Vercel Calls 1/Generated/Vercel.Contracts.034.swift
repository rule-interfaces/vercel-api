import Vercel_Contracts_20
public import Vercel_Contracts_4
public import Vercel_Types
public import Vercel_Types_1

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
            VercelContracts4.V1.Connect.Connectors.Projects.Request.GetQuery(teamId: teamId, slug: slug)
        )
    }

    public func update(
        _ query: VercelContracts4.V1.Connect.Connectors.Projects.Request.UpdateQuery,
        _ request: VercelContracts4.V1.Connect.Connectors.Projects.Request.Update
    ) async throws(Vercel.Failure) -> Vercel.ConnectProjectConnection {
        try await self.contract.v1.connect.connectors.projects.update(connector: self.connector, projectId: self.projectId, query, request)
    }

    public func delete(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) {
        try await self.contract.v1.connect.connectors.projects.delete(
            connector: self.connector,
            projectId: self.projectId,
            VercelContracts4.V1.Connect.Connectors.Projects.Request.DeleteQuery(teamId: teamId, slug: slug)
        )
    }
}

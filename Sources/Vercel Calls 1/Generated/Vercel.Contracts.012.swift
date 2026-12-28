import Vercel_Contracts_20
public import Vercel_Contracts_4
public import Vercel_Types

extension Vercel.Path.V1.Observability.Manage.Configuration {
    public struct Project: Sendable {
        package let contract: VercelContracts.API
        package let projectIdOrName: String
    }
}

extension Vercel.Path.V1.Observability.Manage.Configuration {
    public func project(_ projectIdOrName: String) -> Vercel.Path.V1.Observability.Manage.Configuration.Project { .init(contract: contract, projectIdOrName: projectIdOrName) }
}

extension Vercel.Path.V1.Observability.Manage.Configuration.Project {
    public func replace(
        _ query: VercelContracts4.V1.Observability.Manage.Configuration.Projects.Request.ReplaceQuery,
        _ request: VercelContracts4.V1.Observability.Manage.Configuration.Projects.Request.Replace
    ) async throws(Vercel.Failure) -> VercelContracts4.V1.Observability.Manage.Configuration.Projects.Reply.Replace {
        try await self.contract.v1.observability.manage.configuration.projects.replace(projectIdOrName: self.projectIdOrName, query, request)
    }
}

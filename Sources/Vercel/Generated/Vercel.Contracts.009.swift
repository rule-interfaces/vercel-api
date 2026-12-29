public import Vercel_Contracts_1
import Vercel_Contracts_7
public import Vercel_Types

extension Vercel.Path.V1.Observability.Manage.Configuration {
    public struct Projects: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Observability.Manage.Configuration {
    public var projects: Vercel.Path.V1.Observability.Manage.Configuration.Projects { .init(contract: contract) }
}

extension Vercel.Path.V1.Observability.Manage.Configuration.Projects {
    public func list(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts1.V1.Observability.Manage.Configuration.Projects.Reply.List {
        try await self.contract.v1.observability.manage.configuration.projects.list(VercelContracts1.V1.Observability.Manage.Configuration.Projects.Request.ListQuery(teamId: teamId, slug: slug))
    }
}

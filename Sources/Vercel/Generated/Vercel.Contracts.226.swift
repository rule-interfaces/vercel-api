public import Vercel_Calls_1
public import Vercel_Contracts_10
import Vercel_Contracts_16
import Vercel_Contracts_19
public import Vercel_Types

extension Vercel.Path.V9.Project {
    public struct CustomEnvironments: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
    }
}

extension Vercel.Path.V9.Project {
    public var customEnvironments: Vercel.Path.V9.Project.CustomEnvironments { .init(contract: contract, idOrName: idOrName) }
}

extension Vercel.Path.V9.Project.CustomEnvironments {
    public func list(gitBranch: String? = nil, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts10.V9.Projects.CustomEnvironments.Reply.List {
        try await self.contract.v9.projects.customEnvironments.list(
            idOrName: self.idOrName,
            VercelContracts10.V9.Projects.CustomEnvironments.Request.ListQuery(gitBranch: gitBranch, teamId: teamId, slug: slug)
        )
    }

    public func create(
        _ query: VercelContracts10.V9.Projects.CustomEnvironments.Request.CreateQuery,
        _ request: VercelContracts10.V9.Projects.CustomEnvironments.Request.Create
    ) async throws(Vercel.Failure) -> VercelContracts10.V9.Projects.CustomEnvironments.Reply.Create {
        try await self.contract.v9.projects.customEnvironments.create(idOrName: self.idOrName, query, request)
    }
}

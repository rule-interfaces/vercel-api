public import Vercel_Calls_1
public import Vercel_Contracts_6

extension Vercel.Path.V10.Project {
    public struct Env: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
    }
}

extension Vercel.Path.V10.Project {
    public var env: Vercel.Path.V10.Project.Env { .init(contract: contract, idOrName: idOrName) }
}

extension Vercel.Path.V10.Project.Env {
    public func get(
        gitBranch: String? = nil,
        decrypt: VercelContracts6.V10.Projects.Env.Request.GetQuery.Decrypt? = nil,
        source: String? = nil,
        customEnvironmentId: String? = nil,
        customEnvironmentSlug: String? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts6.V10.Projects.Env.Reply.Get {
        try await self.contract.v10.projects.env.get(
            idOrName: self.idOrName,
            VercelContracts6.V10.Projects.Env.Request.GetQuery(
                gitBranch: gitBranch,
                decrypt: decrypt,
                source: source,
                customEnvironmentId: customEnvironmentId,
                customEnvironmentSlug: customEnvironmentSlug,
                teamId: teamId,
                slug: slug
            )
        )
    }

    public func create(
        _ query: VercelContracts6.V10.Projects.Env.Request.CreateQuery,
        _ request: VercelContracts6.V10.Projects.Env.Request.CreateBody
    ) async throws(Vercel.Failure) -> VercelContracts6.V10.Projects.Env.Reply.Create {
        try await self.contract.v10.projects.env.create(idOrName: self.idOrName, query, request)
    }
}

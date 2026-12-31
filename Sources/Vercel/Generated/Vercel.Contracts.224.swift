public import JSON
public import Vercel_Calls_1
public import Vercel_Contracts_6
public import Vercel_Types_1

extension Vercel.Path.V9.Project {
    public struct Domain: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
        package let domain: String
    }
}

extension Vercel.Path.V9.Project {
    public func domain(_ domain: String) -> Vercel.Path.V9.Project.Domain { .init(contract: contract, idOrName: idOrName, domain: domain) }
}

extension Vercel.Path.V9.Project.Domain {
    public func get(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> Vercel.Domains {
        try await self.contract.v9.projects.domains.get(idOrName: self.idOrName, domain: self.domain, VercelContracts6.V9.Projects.Domains.Request.GetQuery(teamId: teamId, slug: slug))
    }

    public func update(teamId: String? = nil, slug: String? = nil, gitBranch: String? = nil, redirect: String? = nil, redirectStatusCode: Int64? = nil) async throws(Vercel.Failure) -> Vercel.Domains {
        try await self.contract.v9.projects.domains.update(
            idOrName: self.idOrName,
            domain: self.domain,
            VercelContracts6.V9.Projects.Domains.Request.UpdateQuery(teamId: teamId, slug: slug),
            VercelContracts6.V9.Projects.Domains.Request.Update(gitBranch: gitBranch, redirect: redirect, redirectStatusCode: redirectStatusCode)
        )
    }

    public func delete(teamId: String? = nil, slug: String? = nil, removeRedirects: Bool? = nil) async throws(Vercel.Failure) -> JSON {
        try await self.contract.v9.projects.domains.delete(
            idOrName: self.idOrName,
            domain: self.domain,
            VercelContracts6.V9.Projects.Domains.Request.DeleteQuery(teamId: teamId, slug: slug),
            VercelContracts6.V9.Projects.Domains.Request.Delete(removeRedirects: removeRedirects)
        )
    }

    public func verify(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts6.V9.Projects.Domains.Reply.Verify {
        try await self.contract.v9.projects.domains.verify(idOrName: self.idOrName, domain: self.domain, VercelContracts6.V9.Projects.Domains.Request.VerifyQuery(teamId: teamId, slug: slug))
    }
}

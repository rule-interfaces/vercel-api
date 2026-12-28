public import JSON
public import Vercel_Calls_1
public import Vercel_Contracts_10
import Vercel_Contracts_16
import Vercel_Contracts_19
public import Vercel_Types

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
    public func get(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts10.V9.Projects.Domains.Reply.Get {
        try await self.contract.v9.projects.domains.get(idOrName: self.idOrName, domain: self.domain, VercelContracts10.V9.Projects.Domains.Request.GetQuery(teamId: teamId, slug: slug))
    }

    public func update(
        _ query: VercelContracts10.V9.Projects.Domains.Request.UpdateQuery,
        _ request: VercelContracts10.V9.Projects.Domains.Request.Update
    ) async throws(Vercel.Failure) -> VercelContracts10.V9.Projects.Domains.Reply.Update {
        try await self.contract.v9.projects.domains.update(idOrName: self.idOrName, domain: self.domain, query, request)
    }

    public func delete(_ query: VercelContracts10.V9.Projects.Domains.Request.DeleteQuery, _ request: VercelContracts10.V9.Projects.Domains.Request.Delete) async throws(Vercel.Failure) -> JSON {
        try await self.contract.v9.projects.domains.delete(idOrName: self.idOrName, domain: self.domain, query, request)
    }

    public func verify(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts10.V9.Projects.Domains.Reply.Verify {
        try await self.contract.v9.projects.domains.verify(idOrName: self.idOrName, domain: self.domain, VercelContracts10.V9.Projects.Domains.Request.VerifyQuery(teamId: teamId, slug: slug))
    }
}

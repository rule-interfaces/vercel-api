import Vercel_Contracts_2
import Vercel_Contracts_7
public import Vercel_Types
public import Vercel_Types_1

extension Vercel.Path.V1.Project {
    public struct Domain: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
        package let domain: String
    }
}

extension Vercel.Path.V1.Project {
    public func domain(_ domain: String) -> Vercel.Path.V1.Project.Domain { .init(contract: contract, idOrName: idOrName, domain: domain) }
}

extension Vercel.Path.V1.Project.Domain {
    public func move(
        projectId: String,
        teamId: String? = nil,
        slug: String? = nil,
        gitBranch: String? = nil,
        redirect: String? = nil,
        redirectStatusCode: Int64? = nil
    ) async throws(Vercel.Failure) -> Vercel.Domains {
        try await self.contract.v1.projects.domains.move(
            idOrName: self.idOrName,
            domain: self.domain,
            VercelContracts2.V1.Projects.Domains.Request.MoveQuery(teamId: teamId, slug: slug),
            VercelContracts2.V1.Projects.Domains.Request.Move(projectId: projectId, gitBranch: gitBranch, redirect: redirect, redirectStatusCode: redirectStatusCode)
        )
    }
}

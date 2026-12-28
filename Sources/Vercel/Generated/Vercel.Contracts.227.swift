public import Vercel_Calls_1
public import Vercel_Contracts_10
import Vercel_Contracts_16
import Vercel_Contracts_19
public import Vercel_Types

extension Vercel.Path.V9.Project {
    public struct Domains: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
    }
}

extension Vercel.Path.V9.Project {
    public var domains: Vercel.Path.V9.Project.Domains { .init(contract: contract, idOrName: idOrName) }
}

extension Vercel.Path.V9.Project.Domains {
    public func list(
        production: VercelContracts10.V9.Projects.Domains.Request.ListQuery.Production? = nil,
        target: VercelContracts10.V9.Projects.Domains.Request.ListQuery.Target? = nil,
        customEnvironmentId: String? = nil,
        gitBranch: String? = nil,
        redirects: VercelContracts10.V9.Projects.Domains.Request.ListQuery.Redirects? = nil,
        redirect: String? = nil,
        verified: VercelContracts10.V9.Projects.Domains.Request.ListQuery.Verified? = nil,
        limit: Double? = nil,
        since: Double? = nil,
        until: Double? = nil,
        order: VercelContracts10.V9.Projects.Domains.Request.ListQuery.Order? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts10.V9.Projects.Domains.Reply.List {
        try await self.contract.v9.projects.domains.list(
            idOrName: self.idOrName,
            VercelContracts10.V9.Projects.Domains.Request.ListQuery(
                production: production,
                target: target,
                customEnvironmentId: customEnvironmentId,
                gitBranch: gitBranch,
                redirects: redirects,
                redirect: redirect,
                verified: verified,
                limit: limit,
                since: since,
                until: until,
                order: order,
                teamId: teamId,
                slug: slug
            )
        )
    }
}

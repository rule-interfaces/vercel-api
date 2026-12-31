public import Vercel_Calls_1
import Vercel_Contracts_6
public import Vercel_Types_1

extension Vercel.Path.V10 {
    public struct Project: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
    }
}

extension Vercel.Path.V10 {
    public func project(_ idOrName: String) -> Vercel.Path.V10.Project { .init(contract: contract, idOrName: idOrName) }
}

extension Vercel.Path.V10.Project {
    public func add(
        name: String,
        teamId: String? = nil,
        slug: String? = nil,
        gitBranch: String? = nil,
        customEnvironmentId: String? = nil,
        redirect: String? = nil,
        redirectStatusCode: Int64? = nil
    ) async throws(Vercel.Failure) -> Vercel.Domains {
        try await self.contract.v10.projects.add(
            idOrName: self.idOrName,
            VercelContracts6.V10.Projects.Request.AddQuery(teamId: teamId, slug: slug),
            VercelContracts6.V10.Projects.Request.Add(name: name, gitBranch: gitBranch, customEnvironmentId: customEnvironmentId, redirect: redirect, redirectStatusCode: redirectStatusCode)
        )
    }
}

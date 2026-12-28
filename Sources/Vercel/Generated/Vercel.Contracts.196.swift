public import Vercel_Calls_1
import Vercel_Contracts_10
public import Vercel_Contracts_15
import Vercel_Contracts_19
public import Vercel_Types

extension Vercel.Path.V13 {
    public struct Deployment: Sendable {
        package let contract: VercelContracts.API
        package let idOrUrl: String
    }
}

extension Vercel.Path.V13 {
    public func deployment(_ idOrUrl: String) -> Vercel.Path.V13.Deployment { .init(contract: contract, idOrUrl: idOrUrl) }
}

extension Vercel.Path.V13.Deployment {
    public func get(withGitRepoInfo: String? = nil, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts15.V13.Deployments.Reply.Get {
        try await self.contract.v13.deployments.get(idOrUrl: self.idOrUrl, VercelContracts10.V13.Deployments.Request.GetQuery(withGitRepoInfo: withGitRepoInfo, teamId: teamId, slug: slug))
    }

    public func delete(url: String? = nil, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts15.V13.Deployments.Reply.Delete {
        try await self.contract.v13.deployments.delete(idOrUrl: self.idOrUrl, VercelContracts10.V13.Deployments.Request.DeleteQuery(url: url, teamId: teamId, slug: slug))
    }
}

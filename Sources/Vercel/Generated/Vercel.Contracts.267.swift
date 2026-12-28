public import Vercel_Calls_1
public import Vercel_Contracts_10
import Vercel_Contracts_18
public import Vercel_Types

extension Vercel.Path.Repository.Tags {
    public struct List: Sendable {
        package let contract: VercelContracts.API
        package let teamSlug: String
        package let projectSlug: String
        package let repositoryName: String
    }
}

extension Vercel.Path.Repository.Tags {
    public var list: Vercel.Path.Repository.Tags.List { .init(contract: contract, teamSlug: teamSlug, projectSlug: projectSlug, repositoryName: repositoryName) }
}

extension Vercel.Path.Repository.Tags.List {
    public func get(n: Int64? = nil, last: String? = nil) async throws(Vercel.Failure) -> VercelContracts10.V2.Tags.List.Reply.Get {
        try await self.contract.v2.tags.list.get(
            teamSlug: self.teamSlug,
            projectSlug: self.projectSlug,
            repositoryName: self.repositoryName,
            VercelContracts10.V2.Tags.List.Request.GetQuery(n: n, last: last)
        )
    }
}

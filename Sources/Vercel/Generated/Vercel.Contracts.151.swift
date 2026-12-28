public import Vercel_Calls_1
public import Vercel_Contracts_10
import Vercel_Contracts_18
public import Vercel_Types

extension Vercel.Path.V2.VercelCi {
    public struct Invocations: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V2.VercelCi {
    public var invocations: Vercel.Path.V2.VercelCi.Invocations { .init(contract: contract) }
}

extension Vercel.Path.V2.VercelCi.Invocations {
    public func list(
        provider: VercelContracts10.V2.VercelCi.Invocations.Request.ListQuery.Provider? = nil,
        repository: String? = nil,
        branchName: String? = nil,
        snapshot: String? = nil,
        status: [VercelContracts10.V2.VercelCi.Invocations.Request.ListQuery.Status]? = nil,
        conclusion: [VercelContracts10.V2.VercelCi.Invocations.Request.ListQuery.Conclusion]? = nil,
        source: [VercelContracts10.V2.VercelCi.Invocations.Request.ListQuery.Source]? = nil,
        authorGitHubId: String? = nil,
        author: String? = nil,
        createdAfter: Double? = nil,
        createdBefore: Double? = nil,
        limit: Double? = nil,
        cursor: String? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts10.V2.VercelCi.Invocations.Reply.List {
        try await self.contract.v2.vercelCi.invocations.list(
            VercelContracts10.V2.VercelCi.Invocations.Request.ListQuery(
                provider: provider,
                repository: repository,
                branchName: branchName,
                snapshot: snapshot,
                status: status,
                conclusion: conclusion,
                source: source,
                authorGitHubId: authorGitHubId,
                author: author,
                createdAfter: createdAfter,
                createdBefore: createdBefore,
                limit: limit,
                cursor: cursor,
                teamId: teamId,
                slug: slug
            )
        )
    }
}

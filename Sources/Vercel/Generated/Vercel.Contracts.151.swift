public import Vercel_Contracts_5
import Vercel_Contracts_7
public import Vercel_Types

extension Vercel.Path.V1.VercelCi {
    public struct LogSearch: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.VercelCi {
    public var logSearch: Vercel.Path.V1.VercelCi.LogSearch { .init(contract: contract) }
}

extension Vercel.Path.V1.VercelCi.LogSearch {
    public func list(
        invocation: [String],
        search: String,
        level: [VercelContracts5.V1.VercelCi.LogSearch.Request.ListQuery.Level]? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts5.V1.VercelCi.LogSearch.Reply.List {
        try await self.contract.v1.vercelCi.logSearch.list(VercelContracts5.V1.VercelCi.LogSearch.Request.ListQuery(invocation: invocation, search: search, level: level, teamId: teamId, slug: slug))
    }
}

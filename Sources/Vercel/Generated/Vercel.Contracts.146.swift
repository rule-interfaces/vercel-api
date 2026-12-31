public import Vercel_Calls_1
public import Vercel_Contracts_5

extension Vercel.Path.V2.VercelCi {
    public struct Branches: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V2.VercelCi {
    public var branches: Vercel.Path.V2.VercelCi.Branches { .init(contract: contract) }
}

extension Vercel.Path.V2.VercelCi.Branches {
    public func list(query: String? = nil, limit: Double? = nil, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts5.V2.VercelCi.Branches.Reply.List {
        try await self.contract.v2.vercelCi.branches.list(VercelContracts5.V2.VercelCi.Branches.Request.ListQuery(query: query, limit: limit, teamId: teamId, slug: slug))
    }
}

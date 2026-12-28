import Vercel_Contracts_20
public import Vercel_Contracts_8
public import Vercel_Types

extension Vercel.Path.V1.VercelCi.Invocation {
    public struct Tree: Sendable {
        package let contract: VercelContracts.API
        package let invocationId: String
    }
}

extension Vercel.Path.V1.VercelCi.Invocation {
    public var tree: Vercel.Path.V1.VercelCi.Invocation.Tree { .init(contract: contract, invocationId: invocationId) }
}

extension Vercel.Path.V1.VercelCi.Invocation.Tree {
    public func get(attempt: String? = nil, follow: Double? = nil, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get {
        try await self.contract.v1.vercelCi.invocations.tree.get(
            invocationId: self.invocationId,
            VercelContracts8.V1.VercelCi.Invocations.Tree.Request.GetQuery(attempt: attempt, follow: follow, teamId: teamId, slug: slug)
        )
    }
}

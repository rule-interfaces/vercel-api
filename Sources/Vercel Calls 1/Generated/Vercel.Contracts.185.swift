import Vercel_Contracts_20
public import Vercel_Contracts_8
public import Vercel_Types

extension Vercel.Path.V1.VercelCi.Invocation {
    public struct Attempts: Sendable {
        package let contract: VercelContracts.API
        package let invocationId: String
    }
}

extension Vercel.Path.V1.VercelCi.Invocation {
    public var attempts: Vercel.Path.V1.VercelCi.Invocation.Attempts { .init(contract: contract, invocationId: invocationId) }
}

extension Vercel.Path.V1.VercelCi.Invocation.Attempts {
    public func list(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List {
        try await self.contract.v1.vercelCi.invocations.attempts.list(invocationId: self.invocationId, VercelContracts8.V1.VercelCi.Invocations.Attempts.Request.ListQuery(teamId: teamId, slug: slug))
    }
}

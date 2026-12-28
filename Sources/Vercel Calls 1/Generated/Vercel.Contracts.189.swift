import Vercel_Contracts_20
public import Vercel_Contracts_8
public import Vercel_Types

extension Vercel.Path.V1.VercelCi.Invocation.Attempt {
    public struct Logs: Sendable {
        package let contract: VercelContracts.API
        package let invocationId: String
        package let attempt: String
    }
}

extension Vercel.Path.V1.VercelCi.Invocation.Attempt {
    public var logs: Vercel.Path.V1.VercelCi.Invocation.Attempt.Logs { .init(contract: contract, invocationId: invocationId, attempt: attempt) }
}

extension Vercel.Path.V1.VercelCi.Invocation.Attempt.Logs {
    public func get(
        level: [VercelContracts8.V1.VercelCi.Invocations.Attempts.Logs.Request.GetQuery.Level]? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts8.V1.VercelCi.Invocations.Attempts.Logs.Reply.Get {
        try await self.contract.v1.vercelCi.invocations.attempts.logs.get(
            invocationId: self.invocationId,
            attempt: self.attempt,
            VercelContracts8.V1.VercelCi.Invocations.Attempts.Logs.Request.GetQuery(level: level, teamId: teamId, slug: slug)
        )
    }
}

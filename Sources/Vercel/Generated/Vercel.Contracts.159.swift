public import Vercel_Contracts_5
import Vercel_Contracts_7
public import Vercel_Types
public import Vercel_Types_3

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
        level: [VercelContracts5.V1.VercelCi.Invocations.Attempts.Logs.Request.GetQuery.Level]? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> Vercel.GetVercelCiInvocationLogsReply {
        try await self.contract.v1.vercelCi.invocations.attempts.logs.get(
            invocationId: self.invocationId,
            attempt: self.attempt,
            VercelContracts5.V1.VercelCi.Invocations.Attempts.Logs.Request.GetQuery(level: level, teamId: teamId, slug: slug)
        )
    }
}

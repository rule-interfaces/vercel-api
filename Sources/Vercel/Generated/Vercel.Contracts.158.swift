public import Vercel_Contracts_5
import Vercel_Contracts_7
public import Vercel_Types

extension Vercel.Path.V1.VercelCi.Invocation.Attempt {
    public struct JobDefinitions: Sendable {
        package let contract: VercelContracts.API
        package let invocationId: String
        package let attempt: String
    }
}

extension Vercel.Path.V1.VercelCi.Invocation.Attempt {
    public var jobDefinitions: Vercel.Path.V1.VercelCi.Invocation.Attempt.JobDefinitions { .init(contract: contract, invocationId: invocationId, attempt: attempt) }
}

extension Vercel.Path.V1.VercelCi.Invocation.Attempt.JobDefinitions {
    public func list(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions.Reply.List {
        try await self.contract.v1.vercelCi.invocations.attempts.jobDefinitions.list(
            invocationId: self.invocationId,
            attempt: self.attempt,
            VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions.Request.ListQuery(teamId: teamId, slug: slug)
        )
    }
}

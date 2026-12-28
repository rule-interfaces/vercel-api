import Vercel_Contracts_20
public import Vercel_Contracts_8
public import Vercel_Types

extension Vercel.Path.V1.VercelCi.Invocation.Attempt.JobDefinition {
    public struct Run: Sendable {
        package let contract: VercelContracts.API
        package let invocationId: String
        package let attempt: String
        package let jobDefinitionId: String
        package let runAttempt: String
    }
}

extension Vercel.Path.V1.VercelCi.Invocation.Attempt.JobDefinition {
    public func run(_ runAttempt: String) -> Vercel.Path.V1.VercelCi.Invocation.Attempt.JobDefinition.Run {
        .init(contract: contract, invocationId: invocationId, attempt: attempt, jobDefinitionId: jobDefinitionId, runAttempt: runAttempt)
    }
}

extension Vercel.Path.V1.VercelCi.Invocation.Attempt.JobDefinition.Run {
    public func get(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.Get {
        try await self.contract.v1.vercelCi.invocations.attempts.jobDefinitions.runs.get(
            invocationId: self.invocationId,
            attempt: self.attempt,
            jobDefinitionId: self.jobDefinitionId,
            runAttempt: self.runAttempt,
            VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Request.GetQuery(teamId: teamId, slug: slug)
        )
    }
}

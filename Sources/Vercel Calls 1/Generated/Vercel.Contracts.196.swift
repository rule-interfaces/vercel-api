import Vercel_Contracts_20
public import Vercel_Contracts_8
public import Vercel_Types

extension Vercel.Path.V1.VercelCi.Invocation.Attempt.JobDefinition.Run {
    public struct Logs: Sendable {
        package let contract: VercelContracts.API
        package let invocationId: String
        package let attempt: String
        package let jobDefinitionId: String
        package let runAttempt: String
    }
}

extension Vercel.Path.V1.VercelCi.Invocation.Attempt.JobDefinition.Run {
    public var logs: Vercel.Path.V1.VercelCi.Invocation.Attempt.JobDefinition.Run.Logs {
        .init(contract: contract, invocationId: invocationId, attempt: attempt, jobDefinitionId: jobDefinitionId, runAttempt: runAttempt)
    }
}

extension Vercel.Path.V1.VercelCi.Invocation.Attempt.JobDefinition.Run.Logs {
    public func get(
        follow: Double? = nil,
        since: Double? = nil,
        level: [VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Logs.Request.GetQuery.Level]? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Logs.Reply.Get {
        try await self.contract.v1.vercelCi.invocations.attempts.jobDefinitions.runs.logs.get(
            invocationId: self.invocationId,
            attempt: self.attempt,
            jobDefinitionId: self.jobDefinitionId,
            runAttempt: self.runAttempt,
            VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Logs.Request.GetQuery(follow: follow, since: since, level: level, teamId: teamId, slug: slug)
        )
    }
}

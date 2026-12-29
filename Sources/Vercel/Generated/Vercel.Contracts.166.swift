public import Vercel_Contracts_5
import Vercel_Contracts_7
public import Vercel_Types
public import Vercel_Types_3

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
        level: [VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Logs.Request.GetQuery.Level]? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> Vercel.GetVercelCiInvocationLogsReply {
        try await self.contract.v1.vercelCi.invocations.attempts.jobDefinitions.runs.logs.get(
            invocationId: self.invocationId,
            attempt: self.attempt,
            jobDefinitionId: self.jobDefinitionId,
            runAttempt: self.runAttempt,
            VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Logs.Request.GetQuery(follow: follow, since: since, level: level, teamId: teamId, slug: slug)
        )
    }
}

import Vercel_Contracts_20
public import Vercel_Contracts_8
public import Vercel_Types

extension Vercel.Path.V1.VercelCi.Invocation.Attempt.JobDefinition.Run.TaskDefinition.Run {
    public struct Logs: Sendable {
        package let contract: VercelContracts.API
        package let invocationId: String
        package let attempt: String
        package let jobDefinitionId: String
        package let runAttempt: String
        package let taskDefinitionId: String
        package let taskRunAttempt: String
    }
}

extension Vercel.Path.V1.VercelCi.Invocation.Attempt.JobDefinition.Run.TaskDefinition.Run {
    public var logs: Vercel.Path.V1.VercelCi.Invocation.Attempt.JobDefinition.Run.TaskDefinition.Run.Logs {
        .init(
            contract: contract,
            invocationId: invocationId,
            attempt: attempt,
            jobDefinitionId: jobDefinitionId,
            runAttempt: runAttempt,
            taskDefinitionId: taskDefinitionId,
            taskRunAttempt: taskRunAttempt
        )
    }
}

extension Vercel.Path.V1.VercelCi.Invocation.Attempt.JobDefinition.Run.TaskDefinition.Run.Logs {
    public func get(
        follow: Double? = nil,
        since: Double? = nil,
        level: [VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskDefinitions.Runs.Logs.Request.GetQuery.Level]? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskDefinitions.Runs.Logs.Reply.Get {
        try await self.contract.v1.vercelCi.invocations.attempts.jobDefinitions.runs.taskDefinitions.runs.logs.get(
            invocationId: self.invocationId,
            attempt: self.attempt,
            jobDefinitionId: self.jobDefinitionId,
            runAttempt: self.runAttempt,
            taskDefinitionId: self.taskDefinitionId,
            taskRunAttempt: self.taskRunAttempt,
            VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskDefinitions.Runs.Logs.Request.GetQuery(follow: follow, since: since, level: level, teamId: teamId, slug: slug)
        )
    }
}

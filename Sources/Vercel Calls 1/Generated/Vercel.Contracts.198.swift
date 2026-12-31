public import Vercel_Types

extension Vercel.Path.V1.VercelCi.Invocation.Attempt.JobDefinition.Run.TaskDefinition {
    public struct Run: Sendable {
        package let contract: VercelContracts.API
        package let invocationId: String
        package let attempt: String
        package let jobDefinitionId: String
        package let runAttempt: String
        package let taskDefinitionId: String
        package let taskRunAttempt: String
    }
}

extension Vercel.Path.V1.VercelCi.Invocation.Attempt.JobDefinition.Run.TaskDefinition {
    public func run(_ taskRunAttempt: String) -> Vercel.Path.V1.VercelCi.Invocation.Attempt.JobDefinition.Run.TaskDefinition.Run {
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

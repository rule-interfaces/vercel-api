public import Vercel_Types

extension Vercel.Path.V1.VercelCi.Invocation.Attempt.JobDefinition.Run.TaskDefinition {
    public struct Runs: Sendable {
        package let contract: VercelContracts.API
        package let invocationId: String
        package let attempt: String
        package let jobDefinitionId: String
        package let runAttempt: String
        package let taskDefinitionId: String
    }
}

extension Vercel.Path.V1.VercelCi.Invocation.Attempt.JobDefinition.Run.TaskDefinition {
    public var runs: Vercel.Path.V1.VercelCi.Invocation.Attempt.JobDefinition.Run.TaskDefinition.Runs {
        .init(contract: contract, invocationId: invocationId, attempt: attempt, jobDefinitionId: jobDefinitionId, runAttempt: runAttempt, taskDefinitionId: taskDefinitionId)
    }
}

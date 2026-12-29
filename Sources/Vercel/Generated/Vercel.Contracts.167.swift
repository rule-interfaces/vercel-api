public import Vercel_Types

extension Vercel.Path.V1.VercelCi.Invocation.Attempt.JobDefinition.Run {
    public struct TaskDefinition: Sendable {
        package let contract: VercelContracts.API
        package let invocationId: String
        package let attempt: String
        package let jobDefinitionId: String
        package let runAttempt: String
        package let taskDefinitionId: String
    }
}

extension Vercel.Path.V1.VercelCi.Invocation.Attempt.JobDefinition.Run {
    public func taskDefinition(_ taskDefinitionId: String) -> Vercel.Path.V1.VercelCi.Invocation.Attempt.JobDefinition.Run.TaskDefinition {
        .init(contract: contract, invocationId: invocationId, attempt: attempt, jobDefinitionId: jobDefinitionId, runAttempt: runAttempt, taskDefinitionId: taskDefinitionId)
    }
}

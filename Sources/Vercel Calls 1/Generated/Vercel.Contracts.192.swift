import Vercel_Contracts_20
public import Vercel_Contracts_8
public import Vercel_Types

extension Vercel.Path.V1.VercelCi.Invocation.Attempt.JobDefinition {
    public struct Runs: Sendable {
        package let contract: VercelContracts.API
        package let invocationId: String
        package let attempt: String
        package let jobDefinitionId: String
    }
}

extension Vercel.Path.V1.VercelCi.Invocation.Attempt.JobDefinition {
    public var runs: Vercel.Path.V1.VercelCi.Invocation.Attempt.JobDefinition.Runs { .init(contract: contract, invocationId: invocationId, attempt: attempt, jobDefinitionId: jobDefinitionId) }
}

extension Vercel.Path.V1.VercelCi.Invocation.Attempt.JobDefinition.Runs {
    public func list(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.List {
        try await self.contract.v1.vercelCi.invocations.attempts.jobDefinitions.runs.list(
            invocationId: self.invocationId,
            attempt: self.attempt,
            jobDefinitionId: self.jobDefinitionId,
            VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Request.ListQuery(teamId: teamId, slug: slug)
        )
    }
}

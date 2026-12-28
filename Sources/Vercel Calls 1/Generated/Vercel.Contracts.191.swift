import Vercel_Contracts_20
public import Vercel_Contracts_8
public import Vercel_Types

extension Vercel.Path.V1.VercelCi.Invocation.Attempt {
    public struct JobDefinition: Sendable {
        package let contract: VercelContracts.API
        package let invocationId: String
        package let attempt: String
        package let jobDefinitionId: String
    }
}

extension Vercel.Path.V1.VercelCi.Invocation.Attempt {
    public func jobDefinition(_ jobDefinitionId: String) -> Vercel.Path.V1.VercelCi.Invocation.Attempt.JobDefinition {
        .init(contract: contract, invocationId: invocationId, attempt: attempt, jobDefinitionId: jobDefinitionId)
    }
}

extension Vercel.Path.V1.VercelCi.Invocation.Attempt.JobDefinition {
    public func get(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Reply.Get {
        try await self.contract.v1.vercelCi.invocations.attempts.jobDefinitions.get(
            invocationId: self.invocationId,
            attempt: self.attempt,
            jobDefinitionId: self.jobDefinitionId,
            VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Request.GetQuery(teamId: teamId, slug: slug)
        )
    }
}

public import Vercel_Contracts_5
import Vercel_Contracts_7
public import Vercel_Types
public import Vercel_Types_4

extension Vercel.Path.V1.VercelCi.Invocation {
    public struct Attempt: Sendable {
        package let contract: VercelContracts.API
        package let invocationId: String
        package let attempt: String
    }
}

extension Vercel.Path.V1.VercelCi.Invocation {
    public func attempt(_ attempt: String) -> Vercel.Path.V1.VercelCi.Invocation.Attempt { .init(contract: contract, invocationId: invocationId, attempt: attempt) }
}

extension Vercel.Path.V1.VercelCi.Invocation.Attempt {
    public func get(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts5.V1.VercelCi.Invocations.Attempts.Reply.Get {
        try await self.contract.v1.vercelCi.invocations.attempts.get(
            invocationId: self.invocationId,
            attempt: self.attempt,
            VercelContracts5.V1.VercelCi.Invocations.Attempts.Request.GetQuery(teamId: teamId, slug: slug)
        )
    }

    public func retry(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts5.V1.VercelCi.Invocations.Attempts.Reply.Retry {
        try await self.contract.v1.vercelCi.invocations.attempts.retry(
            invocationId: self.invocationId,
            attempt: self.attempt,
            VercelContracts5.V1.VercelCi.Invocations.Attempts.Request.RetryQuery(teamId: teamId, slug: slug)
        )
    }

    public func cancel(slug: String? = nil, teamId: String? = nil) async throws(Vercel.Failure) -> Vercel.CancelVercelCiInvocationReply {
        try await self.contract.v1.vercelCi.invocations.attempts.cancel(
            invocationId: self.invocationId,
            attempt: self.attempt,
            VercelContracts5.V1.VercelCi.Invocations.Attempts.Request.CancelQuery(slug: slug, teamId: teamId)
        )
    }

    public func stop(slug: String? = nil, teamId: String? = nil) async throws(Vercel.Failure) -> Vercel.CancelVercelCiInvocationReply {
        try await self.contract.v1.vercelCi.invocations.attempts.stop(
            invocationId: self.invocationId,
            attempt: self.attempt,
            VercelContracts5.V1.VercelCi.Invocations.Attempts.Request.StopQuery(slug: slug, teamId: teamId)
        )
    }
}

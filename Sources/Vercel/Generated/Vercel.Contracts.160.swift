public import Vercel_Contracts_5
import Vercel_Contracts_7
public import Vercel_Types

extension Vercel.Path.V1.VercelCi.Invocation.Attempt {
    public struct TaskLogs: Sendable {
        package let contract: VercelContracts.API
        package let invocationId: String
        package let attempt: String
    }
}

extension Vercel.Path.V1.VercelCi.Invocation.Attempt {
    public var taskLogs: Vercel.Path.V1.VercelCi.Invocation.Attempt.TaskLogs { .init(contract: contract, invocationId: invocationId, attempt: attempt) }
}

extension Vercel.Path.V1.VercelCi.Invocation.Attempt.TaskLogs {
    public func list(
        task: [String]? = nil,
        conclusion: [VercelContracts5.V1.VercelCi.Invocations.Attempts.TaskLogs.Request.ListQuery.Conclusion]? = nil,
        level: [VercelContracts5.V1.VercelCi.Invocations.Attempts.TaskLogs.Request.ListQuery.Level]? = nil,
        search: String? = nil,
        limit: Double? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts5.V1.VercelCi.Invocations.Attempts.TaskLogs.Reply.List {
        try await self.contract.v1.vercelCi.invocations.attempts.taskLogs.list(
            invocationId: self.invocationId,
            attempt: self.attempt,
            VercelContracts5.V1.VercelCi.Invocations.Attempts.TaskLogs.Request.ListQuery(task: task, conclusion: conclusion, level: level, search: search, limit: limit, teamId: teamId, slug: slug)
        )
    }
}

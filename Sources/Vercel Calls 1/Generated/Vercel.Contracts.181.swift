public import Vercel_Contracts_5
import Vercel_Contracts_7

extension Vercel.Path.V1.VercelCi {
    public struct TaskAnalysis: Sendable {
        package let contract: VercelContracts.API
        package let analysisId: String
    }
}

extension Vercel.Path.V1.VercelCi {
    public func taskAnalysis(_ analysisId: String) -> Vercel.Path.V1.VercelCi.TaskAnalysis { .init(contract: contract, analysisId: analysisId) }
}

extension Vercel.Path.V1.VercelCi.TaskAnalysis {
    public func get(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts5.V1.VercelCi.TaskAnalyses.Reply.Get {
        try await self.contract.v1.vercelCi.taskAnalyses.get(analysisId: self.analysisId, VercelContracts5.V1.VercelCi.TaskAnalyses.Request.GetQuery(teamId: teamId, slug: slug))
    }

    public func pullRequest(
        tasks: [VercelContracts5.V1.VercelCi.TaskAnalyses.Request.PullRequest.Tasks],
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts5.V1.VercelCi.TaskAnalyses.Reply.PullRequest {
        try await self.contract.v1.vercelCi.taskAnalyses.pullRequest(
            analysisId: self.analysisId,
            VercelContracts5.V1.VercelCi.TaskAnalyses.Request.PullRequestQuery(teamId: teamId, slug: slug),
            VercelContracts5.V1.VercelCi.TaskAnalyses.Request.PullRequest(tasks: tasks)
        )
    }
}

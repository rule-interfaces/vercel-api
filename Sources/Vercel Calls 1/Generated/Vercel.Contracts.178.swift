public import Vercel_Contracts_5
import Vercel_Contracts_7

extension Vercel.Path.V1.VercelCi {
    public struct TaskAnalyses: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.VercelCi {
    public var taskAnalyses: Vercel.Path.V1.VercelCi.TaskAnalyses { .init(contract: contract) }
}

extension Vercel.Path.V1.VercelCi.TaskAnalyses {
    public func create(owner: String, repo: String, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts5.V1.VercelCi.TaskAnalyses.Reply.Create {
        try await self.contract.v1.vercelCi.taskAnalyses.create(
            VercelContracts5.V1.VercelCi.TaskAnalyses.Request.CreateQuery(teamId: teamId, slug: slug),
            VercelContracts5.V1.VercelCi.TaskAnalyses.Request.Create(owner: owner, repo: repo)
        )
    }
}

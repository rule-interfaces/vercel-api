import Vercel_Contracts_20
public import Vercel_Contracts_8
public import Vercel_Types

extension Vercel.Path.V1.VercelCi.TaskAnalysis {
    public struct Tasks: Sendable {
        package let contract: VercelContracts.API
        package let analysisId: String
    }
}

extension Vercel.Path.V1.VercelCi.TaskAnalysis {
    public var tasks: Vercel.Path.V1.VercelCi.TaskAnalysis.Tasks { .init(contract: contract, analysisId: analysisId) }
}

extension Vercel.Path.V1.VercelCi.TaskAnalysis.Tasks {
    public func list(
        cursor: String? = nil,
        limit: String? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts8.V1.VercelCi.TaskAnalyses.Tasks.Reply.List {
        try await self.contract.v1.vercelCi.taskAnalyses.tasks.list(
            analysisId: self.analysisId,
            VercelContracts8.V1.VercelCi.TaskAnalyses.Tasks.Request.ListQuery(cursor: cursor, limit: limit, teamId: teamId, slug: slug)
        )
    }
}

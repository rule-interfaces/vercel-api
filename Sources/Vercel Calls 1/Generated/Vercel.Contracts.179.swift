import Vercel_Contracts_20
public import Vercel_Contracts_8
public import Vercel_Types

extension Vercel.Path.V1.VercelCi {
    public struct TaskAnalyses: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.VercelCi {
    public var taskAnalyses: Vercel.Path.V1.VercelCi.TaskAnalyses { .init(contract: contract) }
}

extension Vercel.Path.V1.VercelCi.TaskAnalyses {
    public func create(
        _ query: VercelContracts8.V1.VercelCi.TaskAnalyses.Request.CreateQuery,
        _ request: VercelContracts8.V1.VercelCi.TaskAnalyses.Request.Create
    ) async throws(Vercel.Failure) -> VercelContracts8.V1.VercelCi.TaskAnalyses.Reply.Create {
        try await self.contract.v1.vercelCi.taskAnalyses.create(query, request)
    }
}

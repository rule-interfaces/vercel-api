public import Vercel_Contracts_1
import Vercel_Contracts_7
public import Vercel_Types

extension Vercel.Path.V1.BulkRedirects {
    public struct Restore: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.BulkRedirects {
    public var restore: Vercel.Path.V1.BulkRedirects.Restore { .init(contract: contract) }
}

extension Vercel.Path.V1.BulkRedirects.Restore {
    public func create(
        _ query: VercelContracts1.V1.BulkRedirects.Restore.Request.CreateQuery,
        _ request: VercelContracts1.V1.BulkRedirects.Restore.Request.Create
    ) async throws(Vercel.Failure) -> VercelContracts1.V1.BulkRedirects.Restore.Reply.Create {
        try await self.contract.v1.bulkRedirects.restore.create(query, request)
    }
}

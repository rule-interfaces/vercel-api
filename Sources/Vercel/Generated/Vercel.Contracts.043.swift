public import Vercel_Contracts_2
import Vercel_Contracts_7
public import Vercel_Types

extension Vercel.Path.V1.Domains {
    public struct Record: Sendable {
        package let contract: VercelContracts.API
        package let recordId: String
    }
}

extension Vercel.Path.V1.Domains {
    public func record(_ recordId: String) -> Vercel.Path.V1.Domains.Record { .init(contract: contract, recordId: recordId) }
}

extension Vercel.Path.V1.Domains.Record {
    public func update(
        _ query: VercelContracts2.V1.Domains.Records.Request.UpdateQuery,
        _ request: VercelContracts2.V1.Domains.Records.Request.Update
    ) async throws(Vercel.Failure) -> VercelContracts2.V1.Domains.Records.Reply.Update {
        try await self.contract.v1.domains.records.update(recordId: self.recordId, query, request)
    }
}

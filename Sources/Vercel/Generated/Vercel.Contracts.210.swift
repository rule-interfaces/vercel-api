public import Vercel_Calls_1
public import Vercel_Contracts_11
public import Vercel_Types

extension Vercel.Path.Domains {
    public struct Record: Sendable {
        package let contract: VercelContracts.API
        package let recordId: String
    }
}

extension Vercel.Path.Domains {
    public func record(_ recordId: String) -> Vercel.Path.Domains.Record { .init(contract: contract, recordId: recordId) }
}

extension Vercel.Path.Domains.Record {
    public func get(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts11.Domains.Records.Reply.Get {
        try await self.contract.domains.records.get(recordId: self.recordId, VercelContracts11.Domains.Records.Request.GetQuery(teamId: teamId, slug: slug))
    }
}

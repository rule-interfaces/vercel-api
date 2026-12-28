public import JSON
public import Vercel_Calls_1
import Vercel_Contracts_18
import Vercel_Contracts_9
public import Vercel_Types

extension Vercel.Path.V2.Domain {
    public struct Record: Sendable {
        package let contract: VercelContracts.API
        package let domain: String
        package let recordId: String
    }
}

extension Vercel.Path.V2.Domain {
    public func record(_ recordId: String) -> Vercel.Path.V2.Domain.Record { .init(contract: contract, domain: domain, recordId: recordId) }
}

extension Vercel.Path.V2.Domain.Record {
    public func delete(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> JSON {
        try await self.contract.v2.domains.records.delete(domain: self.domain, recordId: self.recordId, VercelContracts9.V2.Domains.Records.Request.DeleteQuery(teamId: teamId, slug: slug))
    }
}

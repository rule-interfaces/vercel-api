public import Vercel_Calls_1
import Vercel_Contracts_18
public import Vercel_Contracts_9
public import Vercel_Types

extension Vercel.Path.V2.Domain {
    public struct Records: Sendable {
        package let contract: VercelContracts.API
        package let domain: String
    }
}

extension Vercel.Path.V2.Domain {
    public var records: Vercel.Path.V2.Domain.Records { .init(contract: contract, domain: domain) }
}

extension Vercel.Path.V2.Domain.Records {
    public func create(
        _ query: VercelContracts9.V2.Domains.Records.Request.CreateQuery,
        _ request: VercelContracts9.V2.Domains.Records.Request.Create
    ) async throws(Vercel.Failure) -> VercelContracts9.V2.Domains.Records.Reply.Create {
        try await self.contract.v2.domains.records.create(domain: self.domain, query, request)
    }
}

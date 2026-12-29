public import Vercel_Contracts_5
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
        _ query: VercelContracts5.V2.Domains.Records.Request.CreateQuery,
        _ request: VercelContracts5.V2.Domains.Records.Request.Create
    ) async throws(Vercel.Failure) -> VercelContracts5.V2.Domains.Records.Reply.Create {
        try await self.contract.v2.domains.records.create(domain: self.domain, query, request)
    }
}
